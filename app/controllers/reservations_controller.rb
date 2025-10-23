class ReservationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_restaurant, only: [ :new, :create, :available_times ]
  before_action :set_reservation, only: [ :show, :cancel ]

  def index
    @pagy_upcoming, @upcoming_reservations = pagy(current_user.reservations
                                                       .includes(:restaurant)
                                                       .upcoming
                                                       .order(:reservation_date, :reservation_time),
                                                   items: 10, page_param: :upcoming_page)

    @pagy_past, @past_reservations = pagy(current_user.reservations
                                              .includes(:restaurant)
                                              .past
                                              .order(reservation_date: :desc, reservation_time: :desc),
                                          items: 10, page_param: :past_page)
  end

  def show
    @restaurant = @reservation.restaurant
  end

  def new
    @reservation = @restaurant.reservations.build(
      reservation_date: params[:date],
      reservation_time: params[:time],
      party_size: params[:party_size]
    )
    @available_dates = generate_available_dates
    @available_times = generate_available_times

    respond_to do |format|
      format.html # Regular page view
      format.turbo_stream do
        render turbo_stream: turbo_stream.update("reservation-form-container",
                                                 partial: "reservations/modal_form")
      end
    end
  end

  def create
    @reservation = @restaurant.reservations.build(reservation_params)
    @reservation.user = current_user
    @reservation.status = "pending"

    respond_to do |format|
      if @reservation.save
        format.html do
          if @reservation.requires_payment?
            flash[:info] = t("reservations.payment_required",
                           amount: @reservation.down_payment_amount)
            redirect_to new_restaurant_reservation_payment_path(@restaurant, @reservation)
          else
            flash[:success] = t("reservations.created_successfully",
                               confirmation_code: @reservation.confirmation_code)
            redirect_to reservation_path(@reservation)
          end
        end

        format.turbo_stream do
          # For modal submissions, show the reservation confirmation in the modal
          if @reservation.requires_payment?
            render turbo_stream: turbo_stream.update("reservation-form-container",
                                                     partial: "reservations/payment_required_modal",
                                                     locals: { reservation: @reservation })
          else
            render turbo_stream: turbo_stream.update("reservation-form-container",
                                                     partial: "reservations/confirmation_modal",
                                                     locals: { reservation: @reservation })
          end
        end
      else
        @available_dates = generate_available_dates
        @available_times = generate_available_times

        format.html do
          flash.now[:error] = t("reservations.creation_failed")
          render :new, status: :unprocessable_entity
        end

        format.turbo_stream do
          render turbo_stream: turbo_stream.update("reservation-form-container",
                                                   partial: "reservations/modal_form"),
                 status: :unprocessable_entity
        end
      end
    end
  end

  def available_times
    date = Date.parse(params[:date]) rescue Date.current
    @available_times = generate_available_times_for_date(date)

    render partial: "reservations/time_slots"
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
    @restaurant = Restaurant.friendly.find(params[:restaurant_id]) if params[:restaurant_id]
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

  def generate_available_times_for_date(date)
    # This would typically check existing reservations for the date
    # and return only available time slots
    generate_available_times
  end

  def generate_available_dates
    dates = []
    7.times do |i|
      date = Date.current + i.days
      dates << {
        date: date,
        formatted: date.strftime("%A, %B %d"),
        available: true # This would be calculated based on restaurant capacity and existing reservations
      }
    end
    dates
  end
end
