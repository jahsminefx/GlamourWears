class Category < ApplicationRecord
  has_many :products, dependent: :restrict_with_error

  before_validation :set_slug

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true

  scope :ordered, -> { order(:name) }

  def to_param
    slug
  end

  private

  def set_slug
    self.slug = name.to_s.delete("'").parameterize if slug.blank?
  end
end
