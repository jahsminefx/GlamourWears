module Admin
  class BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :require_staff_access

    layout "admin"

    private

    def require_staff_access
      redirect_to root_path, alert: "Admin access is required." unless current_user&.staff_or_higher?
    end
  end
end
