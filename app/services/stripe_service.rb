class StripeService
  class << self
    # Create a checkout session for one-time purchase
    def create_checkout_session(user:, product:, success_url:, cancel_url:)
      Stripe::Checkout::Session.create(
        customer_email: user&.email,
        mode: "payment",
        line_items: [{
          price_data: {
            currency: "gbp",
            product_data: {
              name: product.name,
              description: product.description
            },
            unit_amount: product.price_cents
          },
          quantity: 1
        }],
        success_url: success_url,
        cancel_url: cancel_url,
        shipping_address_collection: {
          allowed_countries: ["GB", "US", "CA", "AU", "NZ", "IE"]
        },
        metadata: {
          user_id: user&.id,
          product_id: product.id
        }
      )
    end

    # Create a checkout session for subscription
    def create_subscription_checkout_session(user:, price_id:, success_url:, cancel_url:)
      Stripe::Checkout::Session.create(
        customer_email: user&.email,
        mode: "subscription",
        line_items: [{
          price: price_id,
          quantity: 1
        }],
        success_url: success_url,
        cancel_url: cancel_url,
        shipping_address_collection: {
          allowed_countries: ["GB", "US", "CA", "AU", "NZ", "IE"]
        },
        metadata: {
          user_id: user&.id
        }
      )
    end

    # Create a customer portal session
    def create_customer_portal_session(customer_id:, return_url:)
      Stripe::BillingPortal::Session.create(
        customer: customer_id,
        return_url: return_url
      )
    end

    # Pause a subscription
    def pause_subscription(subscription_id:)
      Stripe::Subscription.update(
        subscription_id,
        pause_collection: {
          behavior: "mark_uncollectible"
        }
      )
    end

    # Resume a subscription
    def resume_subscription(subscription_id:)
      Stripe::Subscription.update(
        subscription_id,
        pause_collection: ""
      )
    end

    # Cancel a subscription
    def cancel_subscription(subscription_id:, at_period_end: true)
      if at_period_end
        Stripe::Subscription.update(
          subscription_id,
          cancel_at_period_end: true
        )
      else
        Stripe::Subscription.cancel(subscription_id)
      end
    end

    # Retrieve a subscription
    def retrieve_subscription(subscription_id:)
      Stripe::Subscription.retrieve(subscription_id)
    end

    # Retrieve a customer
    def retrieve_customer(customer_id:)
      Stripe::Customer.retrieve(customer_id)
    end
  end
end

