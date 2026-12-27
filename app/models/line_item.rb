class LineItem < ApplicationRecord
	# rows in line_items are children of rows in products and carts
	belongs_to :product
	belongs_to :cart

	def total_price
		product.price * quantity
	end
end
