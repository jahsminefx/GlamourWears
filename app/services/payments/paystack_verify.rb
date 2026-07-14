module Payments
  class PaystackVerify
    Result = Data.define(:success?, :payment, :message)

    def self.call(reference)
      new(reference).call
    end

    def initialize(reference)
      @reference = reference
    end

    def call
      payment = Payment.find_by(reference: reference)
      return Result.new(success?: false, payment: nil, message: "Payment reference not found.") unless payment

      if gateway_success?
        payment.update!(status: "successful", paid_at: Time.current)
        Orders::CompleteOrder.call(payment.order)
        Result.new(success?: true, payment: payment, message: "Payment verified.")
      else
        payment.update!(status: "failed")
        payment.order.update!(payment_status: :failed)
        payment.order.order_items.includes(:product).each do |item|
          Inventory::ReleaseProduct.call(item.product, force: true) if item.product.present?
        end
        Result.new(success?: false, payment: payment, message: "Payment failed.")
      end
    end

    private

    attr_reader :reference

    def gateway_success?
      # Replace this placeholder with a server-side Paystack verify API call.
      ENV.fetch("PAYSTACK_SIMULATE_SUCCESS", "true") == "true"
    end
  end
end
