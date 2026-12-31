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
		post line_items_url, params: { product_id: Product.first.id }

		assert_response :redirect
		follow_redirect!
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
		post line_items_url, params: { product_id: products(:pragprog).id }
		@cart = Cart.find(session[:cart_id])

		assert_difference("Cart.count", -1) do
			delete cart_url(@cart)
		end

		assert_redirected_to store_index_url
	end

	test "should destroy cart via turbo_stream" do
		post line line_items_url, params: { product_id: products(:pragprog).id }
		@cart = Cart.find(session[:cart_id])

		assert_difference("Cart.count") do
			delete cart_url(@cart)
		end

		assert_response :success
		assert_match %r{<div id="cart_\d+{1,}"}, @response.body
	end
end
