require "test_helper"

class LiteralsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get literals_index_url
    assert_response :success
  end
end
