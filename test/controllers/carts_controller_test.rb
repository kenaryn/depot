require "test_helper"

class CartsControllerTest < ActionDispatch::IntegrationTest
	setup do
		@cart = carts(:cart_with_items)
	end

	test "should get index" do
		get carts_url
		assert_response :success
	end

	test "should get new" do
		get new_cart_url
		assert_response :success
	end

	test "should create cart" do
		assert_difference("Cart.count") do
			post carts_url, params: { cart: {} }
		end

		assert_redirected_to cart_url(Cart.last)
	end

	test "should show cart" do
		# Now that we have a protected access, we first need to add a product, whatever that is, in order to create or find the cart and populate 'session[:cart_id]'
		cart = create_session_cart  # CartsController#create send POST /line_items, which answers by '303 See Other' redirection
		get cart_url(cart)  # CartsController#show send GET /carts/:id, which answers by HTTP status '200 OK'

		assert_response :success
	end

	test "should get edit" do
		get edit_cart_url(@cart)
		assert_response :success
	end

	test "should update cart" do
		patch cart_url(@cart), params: { cart: {} }
		assert_redirected_to cart_url(@cart)
	end

	test "should destroy cart" do
		cart = create_session_cart

		assert_difference("Cart.count", -1) do
			delete cart_url(cart)
		end

		assert_redirected_to store_index_url
	end

	test "should destroy cart via turbo_stream" do
		cart = create_session_cart
		cart_id = cart.id  # we need the ID of the cart soon-to-be removed to check against its absence in the 'cart' tag

		assert_difference("Cart.count", -1) do
			delete cart_url(cart), as: :turbo_stream  # Send header 'Accept: text/vnd.turbo-stream.html'
		end

		assert_response :success
		assert_equal "text/vnd.turbo-stream.html", @response.media_type
		assert_dom "turbo-stream[action='replace'][target='cart']"
		refute_match %r{id="cart_#{cart_id}"}, @response.body
		assert_nil session[:cart_id]
	end

	private

	def create_session_cart
		post line_items_url, params: { product_id: products(:pragprog).id }
		Cart.find(session[:cart_id])
	end
end
