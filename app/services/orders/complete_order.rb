module Orders
  class CompleteOrder
    def self.call(order)
      new(order).call
    end

    def initialize(order)
      @order = order
    end

    def call
      Order.transaction do
        order.order_items.includes(:product).each do |item|
          Inventory::MarkProductSold.call(item.product) if item.product.present?
        end

        order.update!(payment_status: :paid, order_status: :processing)
      end

      order
    end

    private

    attr_reader :order
  end
end
