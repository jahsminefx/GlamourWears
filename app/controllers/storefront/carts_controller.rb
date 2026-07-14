module Storefront
  class CartsController < ApplicationController
    def show
      @products = cart_products.includes(:category)
      @total = @products.sum(:price)
    end

    def add
      product = Product.find_by!(slug: params[:product_id])

      if product.available_for_sale?
        cart_product_ids << product.id unless cart_product_ids.include?(product.id)
        redirect_to cart_path, notice: "#{product.name} was added to your cart."
      else
        redirect_to product_path(product), alert: "This item is no longer available."
      end
    end

    def remove
      product = Product.find_by!(slug: params[:product_id])
      session[:cart_product_ids] = cart_product_ids.reject { |id| id == product.id }
      redirect_to cart_path, notice: "Item removed from cart."
    end
  end
end
