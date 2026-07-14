require "test_helper"

module Orders
  class CompleteOrderTest < ActiveSupport::TestCase
    test "marks order paid and products sold out" do
      product = create_product
      order = create_order_with_product(product)
      product.update!(status: :reserved, reserved_until: 10.minutes.from_now)

      CompleteOrder.call(order)

      assert order.reload.paid?
      assert order.processing?
      assert product.reload.sold_out?
      assert_equal 0, product.quantity
    end
  end
end
