require "test_helper"

class StoreControllerTest < ActionDispatch::IntegrationTest
	test "should get index" do
		get store_index_url
		# pp Product.pluck(:title)  # titles present in test DB
		# pp css_select("main ul li h2").map(&:text)  # titles actually rendered in HTML test response

		assert_response :success
		assert_select "nav a", minimum: 4
		assert_dom "main ul li", 3  # second parameter is treated as quantity
		assert_dom "h2", "The Pragmatic Programmer"  # now is treated as expected result
		# assert_dom "div", /\$[,\d]+\.\d\d/
		assert_dom "div", /€\d+\.\d{2}/
	end
end
