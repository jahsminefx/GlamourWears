module Orders
  class CreateOrder
    Result = Data.define(:success?, :order, :message)

    def self.call(products:, customer:, delivery_method:, user: nil, delivery_address: nil)
      new(
        products: products,
        customer: customer,
        delivery_method: delivery_method,
        user: user,
        delivery_address: delivery_address
      ).call
    end

    def initialize(products:, customer:, delivery_method:, user:, delivery_address:)
      @products = products
      @customer = customer
      @delivery_method = delivery_method
      @user = user
      @delivery_address = delivery_address
    end

    def call
      return failure("Your cart is empty.") if products.empty?

      failed_message = nil

      Order.transaction do
        products.each do |product|
          reservation = Inventory::ReserveProduct.call(product)
          unless reservation.success?
            failed_message = reservation.message
            raise ActiveRecord::Rollback
          end
        end

        order = build_order
        products.each { |product| add_order_item(order, product) }
        order.save!

        return success(order)
      rescue ActiveRecord::RecordInvalid => error
        release_products
        return failure(error.record.errors.full_messages.to_sentence)
      end

      release_products
      failure(failed_message.presence || "One or more items could not be reserved.")
    end

    private

    attr_reader :products, :customer, :delivery_method, :user, :delivery_address

    def build_order
      Order.new(
        user: user,
        customer_name: customer[:name],
        customer_email: customer[:email],
        customer_phone: customer[:phone],
        delivery_method: delivery_method,
        delivery_address: delivery_address,
        total_amount: products.sum(&:price),
        payment_status: :pending,
        order_status: :pending_payment
      )
    end

    def add_order_item(order, product)
      order.order_items.build(
        product: product,
        product_name: product.name,
        product_price: product.price,
        quantity: 1
      )
    end

    def release_products
      products.each { |product| Inventory::ReleaseProduct.call(product, force: true) }
    end

    def success(order)
      Result.new(success?: true, order: order, message: "Order created.")
    end

    def failure(message)
      Result.new(success?: false, order: nil, message: message)
    end
  end
end
