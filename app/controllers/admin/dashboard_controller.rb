module Admin
  class DashboardController < BaseController
    def index
      @stats = {
        total_revenue_today: calculate_revenue(:today),
        total_revenue_week: calculate_revenue(:week),
        total_revenue_month: calculate_revenue(:month),
        active_subscriptions: Subscription.active.count,
        waitlist_count: WaitlistEntry.unconverted.count,
        recent_orders: Order.recent.limit(10)
      }
    end

    private

    def calculate_revenue(period)
      orders = case period
      when :today
        Order.paid.where("created_at >= ?", Time.current.beginning_of_day)
      when :week
        Order.paid.where("created_at >= ?", Time.current.beginning_of_week)
      when :month
        Order.paid.where("created_at >= ?", Time.current.beginning_of_month)
      end

      orders.sum(:total_cents) / 100.0
    end
  end
end

