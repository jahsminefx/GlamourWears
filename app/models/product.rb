class Product < ApplicationRecord
  belongs_to :category

  has_many :drop_products, dependent: :destroy
  has_many :drops, through: :drop_products
  has_many :order_items, dependent: :nullify

  has_many_attached :images
  has_one_attached :video

  enum :status, { draft: 0, available: 1, reserved: 2, sold_out: 3 }

  before_validation :set_slug
  before_validation :set_sku

  validates :name, :slug, :price, :quantity, :status, presence: true
  validates :slug, :sku, uniqueness: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :quantity, numericality: { greater_than_or_equal_to: 0 }

  scope :published, -> { where(published: true) }
  scope :featured, -> { where(featured: true) }
  scope :available_for_storefront, -> { published.available.where("quantity > 0") }
  scope :latest, -> { order(created_at: :desc) }

  def to_param
    slug
  end

  def only_one_available?
    quantity == 1 && available?
  end

  def available_for_sale?
    published? && available? && quantity.positive?
  end

  def reservation_expired?
    reserved? && reserved_until.present? && reserved_until <= Time.current
  end

  def reserve_for_checkout!(minutes: 15)
    update!(status: :reserved, reserved_until: minutes.minutes.from_now)
  end

  def release_reservation!
    update!(status: :available, reserved_until: nil) if reserved?
  end

  def mark_sold!
    update!(status: :sold_out, quantity: 0, reserved_until: nil)
  end

  private

  def set_slug
    self.slug = name.to_s.parameterize if slug.blank?
  end

  def set_sku
    return if sku.present?

    token = SecureRandom.hex(3).upcase
    self.sku = "GLAD-#{token}"
  end
end
