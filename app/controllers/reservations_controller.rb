class ReservationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_restaurant, only: [ :new, :create ]
  before_action :set_reservation, only: [ :show, :cancel ]

  def index
    @upcoming_reservations = current_user.reservations
                                        .includes(:restaurant)
                                        .upcoming
                                        .order(:reservation_date, :reservation_time)
                                        .page(params[:upcoming_page]).per(10)

    @past_reservations = current_user.reservations
                                    .includes(:restaurant)
                                    .past
                                    .order(reservation_date: :desc, reservation_time: :desc)
                                    .page(params[:past_page]).per(10)
  end

  def show
    @restaurant = @reservation.restaurant
  end

  def new
    @reservation = @restaurant.reservations.build
    @available_times = generate_available_times
  end

  def create
    @reservation = @restaurant.reservations.build(reservation_params)
    @reservation.user = current_user
    @reservation.status = "pending"

    if @reservation.save
      # Send confirmation email (would be implemented with Action Mailer)
      flash[:success] = t("reservations.created_successfully",
                         confirmation_code: @reservation.confirmation_code)
      redirect_to reservation_path(@reservation)
    else
      @available_times = generate_available_times
      render :new, status: :unprocessable_entity
    end
  end

  def cancel
    if @reservation.status == "pending" || @reservation.status == "confirmed"
      @reservation.update(status: "cancelled")
      flash[:success] = t("reservations.cancelled_successfully")
    else
      flash[:alert] = t("reservations.cannot_cancel")
    end

    redirect_to reservations_path
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id]) if params[:restaurant_id]
  end

  def set_reservation
    @reservation = current_user.reservations.find(params[:id])
  end

  def reservation_params
    params.require(:reservation).permit(:reservation_date, :reservation_time, :party_size, :special_requests)
  end

  def generate_available_times
    times = []
    (10..22).each do |hour|
      [ 0, 30 ].each do |minute|
        time_str = sprintf("%02d:%02d", hour, minute)
        times << time_str
      end
    end
    times
  end
end
