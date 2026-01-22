module Admin
  class SubscriptionsController < BaseController
    def index
      @subscriptions = Subscription.includes(:user).recent.page(params[:page]).per(25)

      if params[:status].present?
        @subscriptions = @subscriptions.where(status: params[:status])
      end
    end

    def show
      @subscription = Subscription.find(params[:id])
    end

    def update
      @subscription = Subscription.find(params[:id])
      service = SubscriptionService.new(@subscription)

      case params[:action_type]
      when "pause"
        service.pause
        redirect_to admin_subscription_path(@subscription), notice: "Subscription paused."
      when "resume"
        service.resume
        redirect_to admin_subscription_path(@subscription), notice: "Subscription resumed."
      when "cancel"
        service.cancel(at_period_end: false)
        redirect_to admin_subscription_path(@subscription), notice: "Subscription canceled."
      else
        redirect_to admin_subscription_path(@subscription), alert: "Invalid action."
      end
    end
  end
end

