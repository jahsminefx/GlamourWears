require "test_helper"

module Orders
  class CreateOrderTest < ActiveSupport::TestCase
    test "creates order and snapshots product price" do
      product = create_product

      result = CreateOrder.call(
        products: [product],
        customer: { name: "Buyer", email: "buyer@example.com", phone: "08044444444" },
        delivery_method: "pickup"
      )

      assert result.success?, result.message
      assert_equal "pending", result.order.payment_status
      assert_equal product.price, result.order.total_amount
      assert_equal product.name, result.order.order_items.first.product_name
      assert_equal product.price, result.order.order_items.first.product_price
      assert product.reload.reserved?
    end

    test "does not order sold out products" do
      result = CreateOrder.call(
        products: [create_product(status: :sold_out, quantity: 0)],
        customer: { name: "Buyer", email: "buyer@example.com", phone: "08044444444" },
        delivery_method: "pickup"
      )

      assert_not result.success?
    end
  end
end
