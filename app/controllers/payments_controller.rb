class PaymentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_reservation, only: [ :new, :create, :show ]
  before_action :set_payment, only: [ :show, :status, :refund ]
  before_action :ensure_payment_required, only: [ :new, :create ]

  def new
    @payment = @reservation.build_payment(
      amount: @reservation.down_payment_amount,
      currency: "IDR",
      payment_gateway: "mock", # Default to mock for development
      status: "pending"
    )

    @payment_methods = available_payment_methods
  end

  def create
    @payment = @reservation.build_payment(payment_params)
    @payment.user = current_user
    @payment.status = "pending"

    if @payment.save
      # Process payment based on gateway
      if @payment.process_payment!
        flash[:success] = t("payments.created_successfully")
        redirect_to payment_path(@payment)
      else
        @payment.update(status: "failed")
        flash[:error] = t("payments.processing_failed")
        render :new, status: :unprocessable_entity
      end
    else
      @payment_methods = available_payment_methods
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @reservation = @payment.reservation
  end

  def status
    # Check payment status with gateway
    # This would typically make an API call to the payment gateway
    render json: {
      status: @payment.status,
      amount: @payment.formatted_amount,
      gateway: @payment.gateway_name,
      method: @payment.payment_method_display,
      paid_at: @payment.paid_at
    }
  end

  def refund
    if @payment.can_refund? && @payment.refund_payment!
      flash[:success] = t("payments.refunded_successfully")
    else
      flash[:error] = t("payments.refund_failed")
    end

    redirect_to payment_path(@payment)
  end

  private

  def set_reservation
    @reservation = current_user.reservations.find(params[:reservation_id])
  end

  def set_payment
    @payment = current_user.payments.find(params[:id])
  end

  def ensure_payment_required
    unless @reservation.requires_payment?
      flash[:alert] = t("payments.not_required")
      redirect_to reservation_path(@reservation)
    end
  end

  def payment_params
    params.require(:payment).permit(:payment_method, :payment_gateway)
  end

  def available_payment_methods
    case Rails.env
    when "development"
      [
        { value: "credit_card", label: "Credit Card (Mock)", gateway: "mock" },
        { value: "bank_transfer", label: "Bank Transfer (Mock)", gateway: "mock" },
        { value: "dana", label: "DANA Wallet (Mock)", gateway: "mock" },
        { value: "ovo", label: "OVO Wallet (Mock)", gateway: "mock" },
        { value: "gopay", label: "GoPay (Mock)", gateway: "mock" }
      ]
    when "production"
      [
        { value: "credit_card", label: "Credit Card", gateway: "midtrans" },
        { value: "bank_transfer", label: "Bank Transfer", gateway: "midtrans" },
        { value: "dana", label: "DANA Wallet", gateway: "dana" },
        { value: "ovo", label: "OVO Wallet", gateway: "ovo" },
        { value: "gopay", label: "GoPay", gateway: "gopay" },
        { value: "qris", label: "QRIS", gateway: "midtrans" }
      ]
    else
      []
    end
  end
end
