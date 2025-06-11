require "test_helper"

class DebugTestControllerTest < ActionDispatch::IntegrationTest
  test "should get inspect" do
    get debug_test_inspect_url
    assert_response :success
  end
end
