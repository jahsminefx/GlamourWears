module Admin
  class DashboardController < BaseController
    def index
      @total_sales = Order.paid.sum(:total_amount)
      @total_orders = Order.count
      @pending_orders = Order.pending_payment.count
      @available_products = Product.available.count
      @reserved_products = Product.reserved.count
      @sold_out_products = Product.sold_out.count
      @pending_pickups = Order.pickup.where(order_status: [
        Order.order_statuses[:processing],
        Order.order_statuses[:ready_for_pickup]
      ]).count
      @pending_deliveries = Order.delivery.where(order_status: [
        Order.order_statuses[:processing],
        Order.order_statuses[:out_for_delivery]
      ]).count
      @vip_signups = VipSignup.count
      @recent_orders = Order.latest.limit(8)
    end
  end
end
