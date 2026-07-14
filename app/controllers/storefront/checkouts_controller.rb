module Storefront
  class CheckoutsController < ApplicationController
    def new
      @products = cart_products.available_for_storefront
      redirect_to cart_path, alert: "Your cart is empty." if @products.empty?
    end

    def create
      products = cart_products.to_a
      result = Orders::CreateOrder.call(
        products: products,
        customer: checkout_customer,
        delivery_method: params[:delivery_method],
        delivery_address: params[:delivery_address],
        user: current_user
      )

      if result.success?
        session[:cart_product_ids] = []
        payment = Payments::PaystackInitialize.call(result.order)
        if payment.success?
          redirect_to payment.authorization_url, allow_other_host: true
        else
          redirect_to checkout_path, alert: payment.message
        end
      else
        redirect_to checkout_path, alert: result.message
      end
    end

    private

    def checkout_customer
      {
        name: params[:customer_name],
        email: params[:customer_email],
        phone: params[:customer_phone]
      }
    end
  end
end
