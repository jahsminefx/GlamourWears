module Storefront
  class CategoriesController < ApplicationController
    def show
      @category = Category.find_by!(slug: params[:slug])
      @products = @category.products.available_for_storefront.latest
    end
  end
end
