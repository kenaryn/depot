require "test_helper"

class LineItemTest < ActiveSupport::TestCase
	test "add a unique item to the cart" do
		cart = carts(:empty_cart)
		product = products(:ruby)
		result = cart.add_product(product)
		result.save!

		assert_equal 1, cart.line_items.count
		assert_equal 1, result.quantity
		assert_equal 43.95, result.price
	end

	test "add a duplicate product to the cart" do
		cart = carts(:cart_with_items)
		product = products(:ruby)  # ruby is already in cart_with_items
		initial_count = cart.line_items.count  # = 2 (ruby + rails)
		result = cart.add_product(product)
		result.save!  # count() run SQL request COUNT(*) which only sees saved records, hereafter, a save is required.

		# line item's amount changes not
		assert_equal initial_count, cart.line_items.count
		# but quantity raises
		assert_equal 2, result.quantity  # = 2
	end
end
