class WebhooksController < ApplicationController
  # Skip CSRF protection for webhook endpoints
  skip_before_action :verify_authenticity_token, only: [ :midtrans, :dana, :ovo, :gopay ]

  # Skip authentication for webhook endpoints
  skip_before_action :authenticate_user!, only: [ :midtrans, :dana, :ovo, :gopay ]

  def midtrans
    # Handle Midtrans webhook notifications
    webhook_data = JSON.parse(request.body.read)

    transaction_id = webhook_data["transaction_id"]
    status = webhook_data["transaction_status"]

    payment = Payment.find_by(transaction_id: transaction_id)

    if payment
      case status
      when "settlement"
        payment.update(
          status: "completed",
          paid_at: Time.current,
          gateway_response: webhook_data.to_json
        )
      when "cancel", "expire", "deny"
        payment.update(
          status: "failed",
          gateway_response: webhook_data.to_json
        )
      end

      render json: { status: "success" }
    else
      render json: { status: "error", message: "Payment not found" }, status: :not_found
    end
  end

  def dana
    # Handle DANA webhook notifications
    webhook_data = JSON.parse(request.body.read)

    # TODO: Implement DANA webhook processing
    # This would verify the webhook signature and process the payment status

    render json: { status: "success" }
  end

  def ovo
    # Handle OVO webhook notifications
    webhook_data = JSON.parse(request.body.read)

    # TODO: Implement OVO webhook processing

    render json: { status: "success" }
  end

  def gopay
    # Handle GoPay webhook notifications
    webhook_data = JSON.parse(request.body.read)

    # TODO: Implement GoPay webhook processing

    render json: { status: "success" }
  end

  private

  def verify_webhook_signature(gateway, payload, signature)
    # Verify webhook signature for security
    # This would implement signature verification for each gateway
    case gateway
    when "midtrans"
      # TODO: Implement Midtrans signature verification
      true
    when "dana"
      # TODO: Implement DANA signature verification
      true
    when "ovo"
      # TODO: Implement OVO signature verification
      true
    when "gopay"
      # TODO: Implement GoPay signature verification
      true
    else
      false
    end
  end
end
