require "test_helper"

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:john)
    @restaurant = restaurants(:sushi_zen)  # Use a restaurant john hasn't reviewed
    @review = reviews(:positive_review)
    sign_in @user
  end

  test "should create review" do
    assert_difference "Review.count", 1 do
      post restaurant_reviews_path(@restaurant), params: {
        review: {
          rating: 5,
          title: "Great food!",
          content: "Really enjoyed the meal here.",
          visit_date: Date.current
        }
      }
    end
    assert_redirected_to restaurant_path(@restaurant)
  end

  test "should destroy own review" do
    # Create a review by the current user
    review = @restaurant.reviews.create!(
      user: @user,
      rating: 4,
      title: "Good food",
      content: "Nice experience",
      visit_date: Date.current
    )

    assert_difference "Review.count", -1 do
      delete restaurant_review_path(@restaurant, review)
    end
    assert_redirected_to restaurant_path(@restaurant)
  end

  test "should not destroy other user's review" do
    # Try to delete someone else's review
    assert_no_difference "Review.count" do
      delete restaurant_review_path(@restaurant, @review)
    end
    assert_redirected_to restaurant_path(@restaurant)
  end

  test "should require authentication" do
    sign_out @user
    post restaurant_reviews_path(@restaurant), params: {
      review: { rating: 5, title: "Test", content: "Test" }
    }
    assert_redirected_to new_user_session_path
  end
end
