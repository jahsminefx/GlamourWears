module Payments
  class PaystackInitialize
    Result = Data.define(:success?, :authorization_url, :reference, :message)

    def self.call(order)
      new(order).call
    end

    def initialize(order)
      @order = order
    end

    def call
      reference = "PSK-#{order.order_number}-#{SecureRandom.hex(2).upcase}"

      Payment.create!(
        order: order,
        gateway: "paystack",
        reference: reference,
        amount: order.total_amount,
        status: "pending"
      )

      Result.new(
        success?: true,
        authorization_url: simulated_authorization_url(reference),
        reference: reference,
        message: "Paystack initialization placeholder created."
      )
    rescue ActiveRecord::RecordInvalid => error
      Result.new(
        success?: false,
        authorization_url: nil,
        reference: nil,
        message: "Payment could not be created: #{error.message}"
      )
    end

    private

    attr_reader :order

    def simulated_authorization_url(reference)
      return ENV["PAYSTACK_CHECKOUT_URL"] if ENV["PAYSTACK_CHECKOUT_URL"].present?

      "/payments/paystack/callback?reference=#{reference}"
    end
  end
end
