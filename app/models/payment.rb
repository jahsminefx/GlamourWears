class Payment < ApplicationRecord
  belongs_to :order

  validates :gateway, :reference, :amount, :status, presence: true
  validates :reference, uniqueness: true
  validates :amount, numericality: { greater_than_or_equal_to: 0 }
end
