module Admin
  class SettingsController < BaseController
    before_action :set_settings

    def edit
      authorize @settings
    end

    def update
      authorize @settings

      if @settings.update(settings_params)
        redirect_to edit_admin_settings_path, notice: "Store settings updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_settings
      @settings = StoreSetting.current
    end

    def settings_params
      params.require(:store_setting).permit(
        :store_name, :address, :phone, :whatsapp, :opening_hours,
        :google_maps_link, :instagram_link, :tiktok_link,
        :pickup_instructions, :delivery_instructions,
        :meta_pixel_id, :tiktok_pixel_id, :google_analytics_id
      )
    end
  end
end
