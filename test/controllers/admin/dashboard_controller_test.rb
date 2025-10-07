require "test_helper"

class Admin::DashboardControllerTest < ActionDispatch::IntegrationTest
  def setup
    @admin_user = admin_users(:super_admin)
    sign_in_admin @admin_user
  end

  test "should get dashboard index when signed in as admin" do
    get admin_root_path
    assert_response :success
  end

  test "should redirect to admin login when not signed in" do
    sign_out @admin_user
    get admin_root_path
    assert_redirected_to new_admin_user_session_path
  end

  test "should show statistics on dashboard" do
    get admin_root_path
    assert_response :success
    assert_select "h1", text: /Dashboard/i
  end
end
