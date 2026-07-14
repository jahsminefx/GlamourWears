class Drop < ApplicationRecord
  has_many :drop_products, dependent: :destroy
  has_many :products, through: :drop_products

  enum :status, { draft: 0, scheduled: 1, live: 2, ended: 3 }

  before_validation :set_slug

  validates :name, :slug, :status, presence: true
  validates :slug, uniqueness: true

  scope :featured, -> { where(featured: true) }
  scope :latest_first, -> { order(starts_at: :desc, created_at: :desc) }

  def to_param
    slug
  end

  def upcoming?
    scheduled? && starts_at.present? && starts_at.future?
  end

  def active_now?
    live? || (starts_at.present? && starts_at <= Time.current && (ends_at.blank? || ends_at > Time.current))
  end

  private

  def set_slug
    self.slug = name.to_s.parameterize if slug.blank?
  end
end
