require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:john)
    sign_in @user
  end

  test "should get show" do
    get user_path(@user)
    assert_response :success
  end

  test "should get edit" do
    get edit_user_path(@user)
    assert_response :success
  end

  test "should update user" do
    patch user_path(@user), params: { user: { name: "Updated Name" } }
    assert_redirected_to user_path(@user)
    @user.reload
    assert_equal "Updated Name", @user.name
  end

  test "should get favorites" do
    get favorites_user_path(@user)
    assert_response :success
  end

  test "should not allow access to other user's profile" do
    other_user = users(:jane)
    get user_path(other_user)
    assert_redirected_to root_path
  end
end
