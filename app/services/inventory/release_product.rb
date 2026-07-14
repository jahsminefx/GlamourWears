module Inventory
  class ReleaseProduct
    def self.call(product, force: false)
      new(product, force: force).call
    end

    def initialize(product, force:)
      @product = product
      @force = force
    end

    def call
      product.with_lock do
        product.reload
        product.release_reservation! if releasable?
      end

      product
    end

    private

    attr_reader :product, :force

    def releasable?
      product.reserved? && (force || product.reservation_expired?)
    end
  end
end
