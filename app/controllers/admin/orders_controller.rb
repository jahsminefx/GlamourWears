module Admin
  class OrdersController < BaseController
    before_action :set_order, only: [:show, :update, :destroy]

    def index
      @orders = policy_scope(Order).includes(:order_items).latest
      @orders = @orders.where(payment_status: params[:payment_status]) if params[:payment_status].present?
      @orders = @orders.where(order_status: params[:order_status]) if params[:order_status].present?
    end

    def show
      authorize @order
    end

    def update
      authorize @order

      if @order.update(order_params)
        redirect_to admin_order_path(@order), notice: "Order updated."
      else
        render :show, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @order
      @order.destroy
      redirect_to admin_orders_path, notice: "Order deleted."
    end

    private

    def set_order
      @order = Order.find_by!(order_number: params[:id])
    end

    def order_params
      params.require(:order).permit(:order_status, :payment_status)
    end
  end
end
