class SubscriptionsController < ApplicationController
  before_action :set_subscription, only: [ :show, :pause, :resume, :cancel ]

  def index
    @subscriptions = current_user.subscriptions.recent
  end

  def show
    # Show subscription details
  end

  def pause
    service = SubscriptionService.new(@subscription)

    if service.pause
      redirect_to subscription_path(@subscription), notice: "Your subscription has been paused."
    else
      redirect_to subscription_path(@subscription), alert: "Unable to pause subscription."
    end
  end

  def resume
    service = SubscriptionService.new(@subscription)

    if service.resume
      redirect_to subscription_path(@subscription), notice: "Your subscription has been resumed."
    else
      redirect_to subscription_path(@subscription), alert: "Unable to resume subscription."
    end
  end

  def cancel
    service = SubscriptionService.new(@subscription)

    if service.cancel(at_period_end: true)
      redirect_to subscription_path(@subscription), notice: "Your subscription will end at the end of the current billing period."
    else
      redirect_to subscription_path(@subscription), alert: "Unable to cancel subscription."
    end
  end

  def billing_portal
    subscription = current_user.subscriptions.active.first

    if subscription
      begin
        portal_session = StripeService.create_customer_portal_session(
          customer_id: subscription.stripe_customer_id,
          return_url: account_url
        )

        redirect_to portal_session.url, allow_other_host: true
      rescue Stripe::StripeError => e
        redirect_to account_path, alert: "Unable to access billing portal."
      end
    else
      redirect_to account_path, alert: "No active subscription found."
    end
  end

  private

  def set_subscription
    @subscription = current_user.subscriptions.find(params[:id])
  end
end

