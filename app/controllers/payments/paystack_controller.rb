module Payments
  class PaystackController < ApplicationController
    protect_from_forgery except: :webhook

    def initialize_payment
      order = Order.find_by!(order_number: params[:order_number])
      result = Payments::PaystackInitialize.call(order)

      if result.success?
        redirect_to result.authorization_url, allow_other_host: true
      else
        redirect_to order_path(order), alert: result.message
      end
    end

    def callback
      result = Payments::PaystackVerify.call(params[:reference])

      if result.success?
        redirect_to order_path(result.payment.order, email: result.payment.order.customer_email), notice: "Payment confirmed. Thank you for shopping Glamour Wears."
      elsif result.payment
        redirect_to order_path(result.payment.order, email: result.payment.order.customer_email), alert: result.message
      else
        redirect_to root_path, alert: result.message
      end
    end

    def webhook
      head :accepted
    end
  end
end

