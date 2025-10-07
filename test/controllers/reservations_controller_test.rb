require "test_helper"

class ReservationsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:john)
    @restaurant = restaurants(:warung_padang)
    @reservation = reservations(:upcoming_reservation)
    sign_in @user
  end

  test "should get index when signed in" do
    get reservations_path
    assert_response :success
  end

  test "should get new" do
    get new_restaurant_reservation_path(@restaurant)
    assert_response :success
  end

  test "should create reservation" do
    assert_difference "Reservation.count", 1 do
      post restaurant_reservations_path(@restaurant), params: {
        reservation: {
          reservation_date: Date.tomorrow,
          reservation_time: "19:00",
          party_size: 2,
          special_requests: "Window seat please"
        }
      }
    end
    assert_redirected_to reservation_path(Reservation.last)
  end

  test "should get show" do
    get reservation_path(@reservation)
    assert_response :success
  end

  test "should cancel reservation" do
    patch cancel_reservation_path(@reservation)
    assert_redirected_to reservations_path
    @reservation.reload
    assert_equal "cancelled", @reservation.status
  end

  test "should require authentication" do
    sign_out @user
    get reservations_path
    assert_redirected_to new_user_session_path
  end
end
