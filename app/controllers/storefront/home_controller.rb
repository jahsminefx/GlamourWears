module Storefront
  class HomeController < ApplicationController
    def index
      @featured_drop = Drop.featured.latest_first.first || Drop.live.latest_first.first
      @latest_products = Product.available_for_storefront.latest.limit(8)
      @gowns = Product.joins(:category).where(categories: { name: "Women's Gowns" }).available_for_storefront.latest.limit(4)
      @featured_products = Product.available_for_storefront.featured.latest.limit(4)
      @vip_signup = VipSignup.new(preferred_category: "Women's Gowns")
    end
  end
end
