ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors, with: :threads)

    setup do
      ActiveRecord::Base.connection.disable_referential_integrity do
        [
          Payment, OrderItem, Order, DropProduct, Drop,
          Product, Category, VipSignup, StoreSetting, User
        ].each(&:delete_all)
      end
    end

    def create_category(name: "Women's Gowns")
      Category.create!(
        name: name,
        slug: "#{name.parameterize}-#{SecureRandom.hex(2)}",
        description: "Test category"
      )
    end

    def create_product(status: :available, published: true, quantity: 1)
      Product.create!(
        name: "Test Gown #{SecureRandom.hex(2)}",
        slug: "test-gown-#{SecureRandom.hex(4)}",
        description: "A test gown.",
        price: 15_000,
        category: create_category,
        size: "M",
        color: "Burgundy",
        material: "Crepe",
        condition: "Excellent",
        sku: "GLAD-#{SecureRandom.hex(3).upcase}",
        quantity: quantity,
        status: status,
        pickup_available: true,
        delivery_available: true,
        featured: true,
        published: published
      )
    end

    def create_order_with_product(product)
      order = Order.create!(
        customer_name: "Buyer",
        customer_email: "buyer@example.com",
        customer_phone: "08044444444",
        delivery_method: :pickup,
        total_amount: product.price,
        payment_status: :pending,
        order_status: :pending_payment
      )
      order.order_items.create!(
        product: product,
        product_name: product.name,
        product_price: product.price,
        quantity: 1
      )
      order
    end
  end
end
