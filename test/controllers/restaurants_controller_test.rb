require "test_helper"

class RestaurantsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @restaurant = restaurants(:warung_padang)
  end

  test "should get index" do
    get restaurants_path
    assert_response :success
  end

  test "should get show" do
    get restaurant_path(@restaurant)
    assert_response :success
  end

  test "should favorite restaurant when signed in" do
    user = users(:john)
    sign_in user
    
    assert_difference "Favorite.count", 1 do
      post favorite_restaurant_path(@restaurant), headers: { "Accept" => "application/json" }
    end
    assert_response :success
  end

  test "should unfavorite restaurant when signed in" do
    user = users(:john)
    sign_in user
    user.favorites.create!(restaurant: @restaurant)
    
    assert_difference "Favorite.count", -1 do
      delete unfavorite_restaurant_path(@restaurant), headers: { "Accept" => "application/json" }
    end
    assert_response :success
  end
end
