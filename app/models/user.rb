class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { customer: 0, staff: 1, admin: 2, super_admin: 3 }

  has_many :orders, dependent: :nullify

  validates :role, presence: true

  def staff_or_higher?
    staff? || admin? || super_admin?
  end

  def admin_or_higher?
    admin? || super_admin?
  end
end
