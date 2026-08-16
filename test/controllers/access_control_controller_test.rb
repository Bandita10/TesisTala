require "test_helper"

class AccessControlControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get access_control_index_url
    assert_response :success
  end
end
