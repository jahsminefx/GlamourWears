class OrderPolicy < ApplicationPolicy
  def index?
    staff?
  end

  def show?
    staff? || record.user == user
  end

  def update?
    staff?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      return scope.all if user&.staff_or_higher?
      return scope.where(user: user) if user

      scope.none
    end
  end
end
