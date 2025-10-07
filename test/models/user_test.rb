require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
  end

  test "should be valid" do
    assert @user.valid?
  end

  test "name should be present" do
    @user.name = "   "
    assert_not @user.valid?
  end

  test "name should not be too long" do
    @user.name = "a" * 101
    assert_not @user.valid?
  end

  test "name should not be too short" do
    @user.name = "a"
    assert_not @user.valid?
  end

  test "email should be present" do
    @user.email = "   "
    assert_not @user.valid?
  end


  test "email addresses should be unique" do
    @user.save!
    duplicate_user = User.new(
      name: "Duplicate User",
      email: @user.email.upcase,
      password: "password123",
      password_confirmation: "password123"
    )
    assert_not duplicate_user.valid?
  end


  test "password should be present (nonblank)" do
    @user.password = @user.password_confirmation = ""
    assert_not @user.valid?
  end

  test "password should have a minimum length" do
    @user.password = @user.password_confirmation = "a" * 5
    assert_not @user.valid?
  end

  test "preferred_language should be valid" do
    @user.preferred_language = "en"
    assert @user.valid?

    @user.preferred_language = "id"
    assert @user.valid?

    @user.preferred_language = "fr"
    assert_not @user.valid?
  end

  test "phone validation should accept valid phone numbers" do
    valid_phones = [ "+6281234567890", "081234567890", "+1-555-123-4567", "555-123-4567" ]
    valid_phones.each do |valid_phone|
      @user.phone = valid_phone
      assert @user.valid?, "#{valid_phone.inspect} should be valid"
    end
  end

  test "phone validation should reject invalid phone numbers" do
    invalid_phones = [ "123", "abc", "123-abc-4567" ]
    invalid_phones.each do |invalid_phone|
      @user.phone = invalid_phone
      assert_not @user.valid?, "#{invalid_phone.inspect} should be invalid"
    end
  end

  test "phone can be blank" do
    @user.phone = ""
    assert @user.valid?
  end

  test "associated reservations should be destroyed" do
    user = users(:john)
    restaurant = restaurants(:warung_padang)
    user.reservations.create!(
      restaurant: restaurant,
      reservation_date: Date.tomorrow,
      reservation_time: Time.parse("19:00"),
      party_size: 2,
      status: "pending"
    )
    assert_difference "Reservation.count", -1 do
      user.destroy
    end
  end
end
