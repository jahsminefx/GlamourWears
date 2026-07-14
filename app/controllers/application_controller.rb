class ApplicationController < ActionController::Base
  include Pundit::Authorization

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  helper_method :current_store_setting, :cart_count

  before_action :configure_permitted_parameters, if: :devise_controller?

  private

  def current_store_setting
    @current_store_setting ||= StoreSetting.current
  end

  def cart_product_ids
    session[:cart_product_ids] ||= []
  end

  def cart_products
    Product.where(id: cart_product_ids)
  end

  def cart_count
    cart_product_ids.size
  end

  def user_not_authorized
    redirect_to root_path, alert: "You are not allowed to access that page."
  end

  def after_sign_in_path_for(resource)
    stored_location_for(resource) || staff_landing_path(resource)
  end

  def staff_landing_path(resource)
    return admin_root_path if resource.respond_to?(:staff_or_higher?) && resource.staff_or_higher?

    root_path
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end
end
