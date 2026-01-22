module Admin
  class CustomersController < BaseController
    def index
      @customers = User.customers.order(created_at: :desc).page(params[:page]).per(25)

      if params[:search].present?
        @customers = @customers.where("email ILIKE ? OR name ILIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
      end
    end

    def show
      @customer = User.find(params[:id])
      @orders = @customer.orders.recent
      @subscriptions = @customer.subscriptions.recent
    end
  end
end

