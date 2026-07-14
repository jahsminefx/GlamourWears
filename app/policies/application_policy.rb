# frozen_string_literal: true

class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    admin?
  end

  def show?
    admin?
  end

  def create?
    admin?
  end

  def new?
    create?
  end

  def update?
    admin?
  end

  def edit?
    update?
  end

  def destroy?
    super_admin?
  end

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      admin? ? scope.all : scope.none
    end

    private

    attr_reader :user, :scope

    def admin?
      user&.admin_or_higher?
    end
  end

  private

  def admin?
    user&.admin_or_higher?
  end

  def staff?
    user&.staff_or_higher?
  end

  def super_admin?
    user&.super_admin?
  end
end
