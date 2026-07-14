module Storefront
  class DropsController < ApplicationController
    def index
      @drops = Drop.latest_first.includes(:products)
    end

    def show
      @drop = Drop.find_by!(slug: params[:slug])
      @products = @drop.products.available_for_storefront.latest
    end

    def latest
      @drop = Drop.featured.latest_first.first || Drop.live.latest_first.first || Drop.latest_first.first

      if @drop
        @products = @drop.products.available_for_storefront.latest
        render :show
      else
        @products = Product.available_for_storefront.latest.limit(12)
      end
    end
  end
end
