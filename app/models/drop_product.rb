class DropProduct < ApplicationRecord
  belongs_to :drop
  belongs_to :product

  validates :product_id, uniqueness: { scope: :drop_id }
end
