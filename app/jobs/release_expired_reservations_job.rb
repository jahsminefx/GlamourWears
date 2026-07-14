class ReleaseExpiredReservationsJob < ApplicationJob
  queue_as :default

  def perform
    Product.reserved.where("reserved_until <= ?", Time.current).find_each do |product|
      Inventory::ReleaseProduct.call(product)
    end
  end
end
