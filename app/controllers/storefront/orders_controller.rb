module Storefront
  class OrdersController < ApplicationController
    def show
      @order = Order.includes(order_items: :product).find_by!(order_number: params[:order_number])

      unless authorized_to_view_order?(@order)
        redirect_to root_path, alert: "You are not authorized to view this order."
      end
    end

    private

    def authorized_to_view_order?(order)
      return true if current_user&.staff_or_higher?
      return true if current_user && order.user == current_user
      return true if params[:email].present? && order.customer_email.downcase == params[:email].downcase

      false
    end
  end
end
