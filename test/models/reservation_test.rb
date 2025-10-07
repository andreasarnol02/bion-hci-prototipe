require "test_helper"

class ReservationTest < ActiveSupport::TestCase
  def setup
    @user = users(:john)
    @restaurant = restaurants(:warung_padang)
    @reservation = Reservation.new(
      user: @user,
      restaurant: @restaurant,
      reservation_date: Date.tomorrow,
      reservation_time: Time.parse("19:00"),
      party_size: 4,
      status: "pending",
      special_requests: "Window table please"
    )
  end

  test "should be valid" do
    assert @reservation.valid?
  end

  test "should require user" do
    @reservation.user = nil
    assert_not @reservation.valid?
  end

  test "should require restaurant" do
    @reservation.restaurant = nil
    assert_not @reservation.valid?
  end

  test "should require reservation date" do
    @reservation.reservation_date = nil
    assert_not @reservation.valid?
  end

  test "should require reservation time" do
    @reservation.reservation_time = nil
    assert_not @reservation.valid?
  end

  test "should require party size" do
    @reservation.party_size = nil
    assert_not @reservation.valid?
  end

  test "party size should be greater than 0" do
    @reservation.party_size = 0
    assert_not @reservation.valid?

    @reservation.party_size = -1
    assert_not @reservation.valid?

    @reservation.party_size = 1
    assert @reservation.valid?
  end

  test "party size should not exceed 20" do
    @reservation.party_size = 21
    assert_not @reservation.valid?

    @reservation.party_size = 20
    assert @reservation.valid?
  end

  test "status should be valid" do
    valid_statuses = %w[pending confirmed cancelled completed]
    valid_statuses.each do |status|
      @reservation.status = status
      assert @reservation.valid?, "#{status} should be valid"
    end

    @reservation.status = "invalid_status"
    assert_not @reservation.valid?
  end

  test "reservation date cannot be in the past" do
    @reservation.reservation_date = Date.yesterday
    assert_not @reservation.valid?
  end

  test "reservation time cannot be in the past for today" do
    @reservation.reservation_date = Date.current
    @reservation.reservation_time = Time.current - 1.hour
    assert_not @reservation.valid?
  end

  test "party size cannot exceed restaurant capacity" do
    @reservation.party_size = @restaurant.capacity + 1
    assert_not @reservation.valid?
  end

  test "should generate confirmation code before create" do
    @reservation.save
    assert_not_nil @reservation.confirmation_code
    assert_equal 8, @reservation.confirmation_code.length
  end

  test "datetime should combine date and time" do
    expected_datetime = DateTime.new(
      @reservation.reservation_date.year,
      @reservation.reservation_date.month,
      @reservation.reservation_date.day,
      @reservation.reservation_time.hour,
      @reservation.reservation_time.min
    )
    assert_equal expected_datetime, @reservation.datetime
  end

  test "formatted_datetime should return readable format" do
    formatted = @reservation.formatted_datetime
    assert_includes formatted, @reservation.reservation_date.strftime("%B %d, %Y")
    assert_includes formatted, @reservation.reservation_time.strftime("%I:%M %p")
  end

  test "scopes should work correctly" do
    @reservation.save

    # Test upcoming scope
    upcoming = Reservation.upcoming
    assert_includes upcoming, @reservation

    # Test by_status scope
    pending_reservations = Reservation.by_status("pending")
    assert_includes pending_reservations, @reservation
  end
end
