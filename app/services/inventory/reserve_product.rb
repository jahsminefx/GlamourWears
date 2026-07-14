module Inventory
  class ReserveProduct
    Result = Data.define(:success?, :product, :message)

    def self.call(product, minutes: 15)
      new(product, minutes: minutes).call
    end

    def initialize(product, minutes:)
      @product = product
      @minutes = minutes
    end

    def call
      product.with_lock do
        product.reload

        return failure("This item is no longer available.") unless product.available_for_sale?

        product.reserve_for_checkout!(minutes: minutes)
        success("Item reserved for checkout.")
      end
    end

    private

    attr_reader :product, :minutes

    def success(message)
      Result.new(success?: true, product: product, message: message)
    end

    def failure(message)
      Result.new(success?: false, product: product, message: message)
    end
  end
end
