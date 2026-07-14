module Storefront
  class VipSignupsController < ApplicationController
    def new
      @vip_signup = VipSignup.new(preferred_category: "Women's Gowns")
    end

    def create
      @vip_signup = VipSignup.new(vip_signup_params)

      if @vip_signup.save
        redirect_to glamour_wears_club_path, notice: "Welcome to the Glamour Wears Club. Your code is #{@vip_signup.discount_code}."
      else
        render :new, status: :unprocessable_entity
      end
    end

    private

    def vip_signup_params
      params.require(:vip_signup).permit(:name, :email, :phone, :preferred_category)
    end
  end
end

