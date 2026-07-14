module Storefront
  class ProductsController < ApplicationController
    def index
      @categories = Category.ordered
      @products = Product.available_for_storefront.includes(:category, images_attachments: :blob).latest
      @products = @products.where(category: Category.find_by(slug: params[:category])) if params[:category].present?
      @products = @products.where("name LIKE ?", "%#{Product.sanitize_sql_like(params[:q])}%") if params[:q].present?
    end

    def show
      @product = Product.published.find_by!(slug: params[:slug])
      @related_products = Product.available_for_storefront
        .where(category: @product.category)
        .where.not(id: @product.id)
        .latest
        .limit(4)
    end
  end
end
