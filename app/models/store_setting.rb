class StoreSetting < ApplicationRecord
  validates :store_name, presence: true

  def self.current
    first_or_create!(store_name: "Glamour Wears")
  end
end

