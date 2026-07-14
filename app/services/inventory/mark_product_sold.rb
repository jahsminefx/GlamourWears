module Inventory
  class MarkProductSold
    def self.call(product)
      new(product).call
    end

    def initialize(product)
      @product = product
    end

    def call
      product.with_lock do
        product.reload
        product.mark_sold!
      end

      product
    end

    private

    attr_reader :product
  end
end
