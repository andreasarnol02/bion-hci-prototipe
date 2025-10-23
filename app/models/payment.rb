class Payment < ApplicationRecord
  belongs_to :reservation
  belongs_to :user

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :currency, presence: true, inclusion: { in: %w[IDR USD] }
  validates :payment_method, presence: true, inclusion: { in: %w[credit_card bank_transfer dana ovo gopay qris] }
  validates :payment_gateway, presence: true, inclusion: { in: %w[midtrans dana ovo gopay mock] }
  validates :status, presence: true, inclusion: { in: %w[pending processing completed failed refunded cancelled] }
  validates :transaction_id, uniqueness: true, allow_blank: true

  scope :completed, -> { where(status: "completed") }
  scope :pending, -> { where(status: "pending") }
  scope :failed, -> { where(status: "failed") }
  scope :by_gateway, ->(gateway) { where(payment_gateway: gateway) if gateway.present? }
  scope :recent, -> { order(created_at: :desc) }

  before_create :generate_transaction_id
  after_update :update_reservation_status

  def pending?
    status == "pending"
  end

  def completed?
    status == "completed"
  end

  def failed?
    status == "failed"
  end

  def refunded?
    status == "refunded"
  end

  def formatted_amount
    "#{currency} #{amount.to_f}"
  end

  def gateway_name
    case payment_gateway
    when "midtrans"
      "Midtrans"
    when "dana"
      "DANA"
    when "ovo"
      "OVO"
    when "gopay"
      "GoPay"
    when "mock"
      "Mock Gateway"
    else
      payment_gateway.humanize
    end
  end

  def payment_method_display
    case payment_method
    when "credit_card"
      "Credit Card"
    when "bank_transfer"
      "Bank Transfer"
    when "dana"
      "DANA Wallet"
    when "ovo"
      "OVO Wallet"
    when "gopay"
      "GoPay"
    when "qris"
      "QRIS"
    else
      payment_method.humanize
    end
  end

  def can_refund?
    completed? && paid_at.present? && paid_at > 7.days.ago
  end

  def process_payment!
    return false unless pending?

    case payment_gateway
    when "mock"
      process_mock_payment
    when "midtrans"
      process_midtrans_payment
    when "dana"
      process_dana_payment
    when "ovo"
      process_ovo_payment
    when "gopay"
      process_gopay_payment
    else
      false
    end
  end

  def refund_payment!
    return false unless can_refund?

    case payment_gateway
    when "mock"
      refund_mock_payment
    when "midtrans"
      refund_midtrans_payment
    else
      false
    end
  end

  private

  def generate_transaction_id
    self.transaction_id = "PAY_#{SecureRandom.hex(8).upcase}" if transaction_id.blank?
  end

  def update_reservation_status
    if completed? && reservation.status == "pending"
      reservation.update(status: "confirmed")
    elsif failed? && reservation.status == "pending"
      reservation.update(status: "cancelled")
    end
  end

  def process_mock_payment
    # Mock payment processing for development
    update(
      status: "completed",
      paid_at: Time.current,
      gateway_response: { mock: true, success: true }.to_json
    )
    true
  end

  def process_midtrans_payment
    # TODO: Implement Midtrans integration
    # This would integrate with Midtrans API
    false
  end

  def process_dana_payment
    # TODO: Implement DANA integration
    false
  end

  def process_ovo_payment
    # TODO: Implement OVO integration
    false
  end

  def process_gopay_payment
    # TODO: Implement GoPay integration
    false
  end

  def refund_mock_payment
    update(
      status: "refunded",
      gateway_response: { mock: true, refund: true }.to_json
    )
    true
  end

  def refund_midtrans_payment
    # TODO: Implement Midtrans refund
    false
  end
end
