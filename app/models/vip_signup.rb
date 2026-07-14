class VipSignup < ApplicationRecord
  PREFERRED_CATEGORIES = [
    "Women's Gowns",
    "Men's Clothing",
    "Headties",
    "Unsewn Materials",
    "All Drops"
  ].freeze

  before_validation :set_discount_code

  validates :name, :phone, :preferred_category, :discount_code, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :preferred_category, inclusion: { in: PREFERRED_CATEGORIES }
  validates :discount_code, uniqueness: true

  private

  def set_discount_code
    self.discount_code = "GLAD15-#{SecureRandom.hex(2).upcase}" if discount_code.blank?
  end
end
