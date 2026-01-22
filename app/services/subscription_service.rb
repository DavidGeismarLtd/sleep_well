class SubscriptionService
  def initialize(subscription)
    @subscription = subscription
  end

  def pause
    return false if @subscription.paused? || @subscription.canceled?

    stripe_subscription = StripeService.pause_subscription(
      subscription_id: @subscription.stripe_subscription_id
    )

    @subscription.pause!
    true
  rescue Stripe::StripeError => e
    Rails.logger.error("Failed to pause subscription: #{e.message}")
    false
  end

  def resume
    return false unless @subscription.paused?

    stripe_subscription = StripeService.resume_subscription(
      subscription_id: @subscription.stripe_subscription_id
    )

    @subscription.resume!
    true
  rescue Stripe::StripeError => e
    Rails.logger.error("Failed to resume subscription: #{e.message}")
    false
  end

  def cancel(at_period_end: true)
    return false if @subscription.canceled?

    stripe_subscription = StripeService.cancel_subscription(
      subscription_id: @subscription.stripe_subscription_id,
      at_period_end: at_period_end
    )

    if at_period_end
      @subscription.update!(cancel_at: stripe_subscription.cancel_at)
    else
      @subscription.cancel!
    end

    true
  rescue Stripe::StripeError => e
    Rails.logger.error("Failed to cancel subscription: #{e.message}")
    false
  end

  def sync_with_stripe
    stripe_subscription = StripeService.retrieve_subscription(
      subscription_id: @subscription.stripe_subscription_id
    )

    @subscription.update!(
      status: stripe_subscription.status,
      current_period_start: Time.at(stripe_subscription.current_period_start),
      current_period_end: Time.at(stripe_subscription.current_period_end),
      cancel_at: stripe_subscription.cancel_at ? Time.at(stripe_subscription.cancel_at) : nil
    )

    @subscription
  rescue Stripe::StripeError => e
    Rails.logger.error("Failed to sync subscription: #{e.message}")
    nil
  end
end

