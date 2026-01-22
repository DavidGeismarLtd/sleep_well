module Admin
  class OrdersController < BaseController
    def index
      @orders = Order.includes(:user).recent.page(params[:page]).per(25)

      if params[:status].present?
        @orders = @orders.where(status: params[:status])
      end

      if params[:search].present?
        @orders = @orders.joins(:user).where("users.email ILIKE ?", "%#{params[:search]}%")
      end
    end

    def show
      @order = Order.find(params[:id])
    end

    def update
      @order = Order.find(params[:id])

      if @order.update(order_params)
        redirect_to admin_order_path(@order), notice: "Order updated successfully."
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def order_params
      params.require(:order).permit(:status)
    end
  end
end

