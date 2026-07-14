module Admin
  class VipSignupsController < BaseController
    before_action :set_vip_signup, only: [:show, :destroy]

    def index
      @vip_signups = policy_scope(VipSignup).order(created_at: :desc)
      @vip_signups = @vip_signups.where(preferred_category: params[:preferred_category]) if params[:preferred_category].present?
    end

    def show
      authorize @vip_signup
    end

    def destroy
      authorize @vip_signup
      @vip_signup.destroy
      redirect_to admin_vip_signups_path, notice: "Signup deleted."
    end

    private

    def set_vip_signup
      @vip_signup = VipSignup.find(params[:id])
    end
  end
end
