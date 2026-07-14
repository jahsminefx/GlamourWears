require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "available published product can be sold" do
    assert create_product.available_for_sale?
  end

  test "sold out product cannot be sold" do
    assert_not create_product(status: :sold_out, quantity: 0).available_for_sale?
  end

  test "reserve and release product" do
    product = create_product

    product.reserve_for_checkout!
    assert product.reserved?
    assert product.reserved_until.present?

    product.release_reservation!
    assert product.available?
    assert_nil product.reserved_until
  end

  test "mark sold clears quantity and reservation" do
    product = create_product

    product.reserve_for_checkout!
    product.mark_sold!

    assert product.sold_out?
    assert_equal 0, product.quantity
    assert_nil product.reserved_until
  end
end
