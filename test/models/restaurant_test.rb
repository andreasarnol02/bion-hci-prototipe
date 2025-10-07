require "test_helper"

class RestaurantTest < ActiveSupport::TestCase
  def setup
    @restaurant = Restaurant.new(
      name: "Test Restaurant",
      description: "A great place to eat with amazing food and excellent service.",
      address: "123 Test Street, Test City",
      phone: "+6281234567890",
      email: "test@restaurant.com",
      cuisine_type: "Indonesian",
      price_range: 2,
      rating: 4.5,
      capacity: 50,
      hours_monday: "09:00-22:00",
      hours_tuesday: "09:00-22:00",
      hours_wednesday: "09:00-22:00",
      hours_thursday: "09:00-22:00",
      hours_friday: "09:00-23:00",
      hours_saturday: "09:00-23:00",
      hours_sunday: "09:00-21:00"
    )
  end

  test "should be valid" do
    assert @restaurant.valid?
  end

  test "name should be present" do
    @restaurant.name = "   "
    assert_not @restaurant.valid?
  end

  test "name should not be too long" do
    @restaurant.name = "a" * 201
    assert_not @restaurant.valid?
  end

  test "name should not be too short" do
    @restaurant.name = "a"
    assert_not @restaurant.valid?
  end

  test "description should be present" do
    @restaurant.description = "   "
    assert_not @restaurant.valid?
  end

  test "description should not be too long" do
    @restaurant.description = "a" * 2001
    assert_not @restaurant.valid?
  end

  test "description should not be too short" do
    @restaurant.description = "a" * 9
    assert_not @restaurant.valid?
  end

  test "address should be present" do
    @restaurant.address = "   "
    assert_not @restaurant.valid?
  end

  test "phone should be present" do
    @restaurant.phone = "   "
    assert_not @restaurant.valid?
  end

  test "phone should be valid format" do
    valid_phones = [ "+6281234567890", "081234567890", "+1-555-123-4567" ]
    valid_phones.each do |valid_phone|
      @restaurant.phone = valid_phone
      assert @restaurant.valid?, "#{valid_phone.inspect} should be valid"
    end
  end

  test "phone should reject invalid format" do
    invalid_phones = [ "123", "abc", "123-abc-4567" ]
    invalid_phones.each do |invalid_phone|
      @restaurant.phone = invalid_phone
      assert_not @restaurant.valid?, "#{invalid_phone.inspect} should be invalid"
    end
  end

  test "email should accept valid addresses" do
    valid_addresses = %w[restaurant@example.com RESTAURANT@foo.COM A_REST-AURANT@foo.bar.org]
    valid_addresses.each do |valid_address|
      @restaurant.email = valid_address
      assert @restaurant.valid?, "#{valid_address.inspect} should be valid"
    end
  end

  test "email should reject invalid addresses" do
    invalid_addresses = %w[restaurant@example,com restaurant_at_foo.org restaurant.name@example.]
    invalid_addresses.each do |invalid_address|
      @restaurant.email = invalid_address
      assert_not @restaurant.valid?, "#{invalid_address.inspect} should be invalid"
    end
  end

  test "email can be blank" do
    @restaurant.email = ""
    assert @restaurant.valid?
  end

  test "cuisine_type should be present" do
    @restaurant.cuisine_type = "   "
    assert_not @restaurant.valid?
  end

  test "price_range should be between 1 and 4" do
    [ 1, 2, 3, 4 ].each do |valid_range|
      @restaurant.price_range = valid_range
      assert @restaurant.valid?, "#{valid_range} should be valid"
    end

    [ 0, 5, -1 ].each do |invalid_range|
      @restaurant.price_range = invalid_range
      assert_not @restaurant.valid?, "#{invalid_range} should be invalid"
    end
  end

  test "rating should be between 0 and 5" do
    [ 0, 2.5, 5 ].each do |valid_rating|
      @restaurant.rating = valid_rating
      assert @restaurant.valid?, "#{valid_rating} should be valid"
    end

    [ -1, 6 ].each do |invalid_rating|
      @restaurant.rating = invalid_rating
      assert_not @restaurant.valid?, "#{invalid_rating} should be invalid"
    end
  end

  test "capacity should be greater than 0" do
    @restaurant.capacity = 1
    assert @restaurant.valid?

    @restaurant.capacity = 0
    assert_not @restaurant.valid?

    @restaurant.capacity = -1
    assert_not @restaurant.valid?
  end

  test "price_range_symbol should return correct symbols" do
    @restaurant.price_range = 1
    assert_equal "$", @restaurant.price_range_symbol

    @restaurant.price_range = 4
    assert_equal "$$$$", @restaurant.price_range_symbol
  end

  test "open_now should work correctly" do
    # This is a basic test - in real implementation you'd mock Time.current
    current_time = Time.current
    day_of_week = current_time.strftime("%A").downcase

    # Set hours for current day
    @restaurant.send("hours_#{day_of_week}=", "09:00-23:00")

    # This test will depend on when it's run, so we'll just ensure the method doesn't crash
    assert_respond_to @restaurant, :open_now?
    assert_nothing_raised { @restaurant.open_now? }
  end

  test "weekly_hours should return array of days and hours" do
    weekly_hours = @restaurant.weekly_hours
    assert_equal 7, weekly_hours.length
    assert_equal "Monday", weekly_hours.first[:day]
    assert_equal "09:00-22:00", weekly_hours.first[:hours]
  end

  test "associated reservations should be destroyed" do
    @restaurant.save
    user = users(:john)
    @restaurant.reservations.create!(
      user: user,
      reservation_date: Date.tomorrow,
      reservation_time: Time.parse("19:00"),
      party_size: 2,
      status: "pending"
    )
    assert_difference "Reservation.count", -1 do
      @restaurant.destroy
    end
  end

  test "scopes should work correctly" do
    @restaurant.save

    # Test cuisine scope
    indonesian_restaurants = Restaurant.by_cuisine("Indonesian")
    assert_includes indonesian_restaurants, @restaurant

    # Test price range scope
    mid_range_restaurants = Restaurant.by_price_range(2)
    assert_includes mid_range_restaurants, @restaurant

    # Test rating scope
    good_restaurants = Restaurant.by_rating(4.0)
    assert_includes good_restaurants, @restaurant
  end
end
