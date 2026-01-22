class ProcessStripeWebhookJob < ApplicationJob
  queue_as :default

  def perform(event_json)
    event = JSON.parse(event_json, object_class: OpenStruct)

    case event.type
    when "checkout.session.completed"
      handle_checkout_completed(event.data.object)
    when "invoice.paid"
      handle_invoice_paid(event.data.object)
    when "invoice.payment_failed"
      handle_payment_failed(event.data.object)
    when "customer.subscription.created"
      handle_subscription_created(event.data.object)
    when "customer.subscription.updated"
      handle_subscription_updated(event.data.object)
    when "customer.subscription.deleted"
      handle_subscription_deleted(event.data.object)
    end
  end

  private

  def handle_checkout_completed(session)
    user = User.find_by(email: session.customer_details.email)
    return unless user

    # Create order
    order = user.orders.find_or_create_by(stripe_checkout_session_id: session.id) do |o|
      o.stripe_payment_intent_id = session.payment_intent
      o.total_cents = session.amount_total
      o.status = "paid"
      o.shipping_name = session.customer_details.name
      o.shipping_email = session.customer_details.email

      if session.shipping_details
        o.shipping_address_line1 = session.shipping_details.address.line1
        o.shipping_address_line2 = session.shipping_details.address.line2
        o.shipping_city = session.shipping_details.address.city
        o.shipping_state = session.shipping_details.address.state
        o.shipping_postal_code = session.shipping_details.address.postal_code
        o.shipping_country = session.shipping_details.address.country
      end
    end

    # Mark waitlist entry as converted if exists
    waitlist_entry = WaitlistEntry.find_by(email: user.email)
    waitlist_entry&.mark_as_converted!
  end

  def handle_subscription_created(stripe_subscription)
    user = User.find_by(email: Stripe::Customer.retrieve(stripe_subscription.customer).email)
    return unless user

    Subscription.find_or_create_by(stripe_subscription_id: stripe_subscription.id) do |sub|
      sub.user = user
      sub.stripe_customer_id = stripe_subscription.customer
      sub.status = stripe_subscription.status
      sub.current_period_start = Time.at(stripe_subscription.current_period_start)
      sub.current_period_end = Time.at(stripe_subscription.current_period_end)
    end
  end

  def handle_subscription_updated(stripe_subscription)
    subscription = Subscription.find_by(stripe_subscription_id: stripe_subscription.id)
    return unless subscription

    subscription.update(
      status: stripe_subscription.status,
      current_period_start: Time.at(stripe_subscription.current_period_start),
      current_period_end: Time.at(stripe_subscription.current_period_end),
      cancel_at: stripe_subscription.cancel_at ? Time.at(stripe_subscription.cancel_at) : nil
    )
  end

  def handle_subscription_deleted(stripe_subscription)
    subscription = Subscription.find_by(stripe_subscription_id: stripe_subscription.id)
    return unless subscription

    subscription.cancel!
  end

  def handle_invoice_paid(invoice)
    subscription = Subscription.find_by(stripe_subscription_id: invoice.subscription)
    return unless subscription

    # Create order for subscription renewal
    subscription.user.orders.create!(
      stripe_payment_intent_id: invoice.payment_intent,
      total_cents: invoice.amount_paid,
      status: "paid"
    )
  end

  def handle_payment_failed(invoice)
    subscription = Subscription.find_by(stripe_subscription_id: invoice.subscription)
    return unless subscription

    # TODO: Send payment failed email
    # SubscriptionMailer.payment_failed(subscription).deliver_later
  end
end

