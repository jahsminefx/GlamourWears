class Order < ApplicationRecord
  belongs_to :user, optional: true

  has_many :order_items, dependent: :destroy
  has_many :payments, dependent: :destroy

  enum :delivery_method, { pickup: 0, delivery: 1 }
  enum :payment_status, { pending: 0, paid: 1, failed: 2, refunded: 3 }
  enum :order_status, {
    pending_payment: 0,
    processing: 1,
    ready_for_pickup: 2,
    out_for_delivery: 3,
    completed: 4,
    cancelled: 5
  }

  before_validation :set_order_number
  before_validation :set_pickup_code, if: :pickup?

  validates :order_number, :customer_name, :customer_email, :customer_phone, presence: true
  validates :order_number, uniqueness: true
  validates :pickup_code, uniqueness: true, allow_blank: true
  validates :total_amount, numericality: { greater_than_or_equal_to: 0 }

  scope :latest, -> { order(created_at: :desc) }

  def to_param
    order_number
  end

  private

  def set_order_number
    self.order_number = "GT-#{Time.current.strftime('%y%m%d')}-#{SecureRandom.hex(3).upcase}" if order_number.blank?
  end

  def set_pickup_code
    self.pickup_code = "GLAD-#{SecureRandom.random_number(9000) + 1000}" if pickup_code.blank?
  end
end
