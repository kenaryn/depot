class StoreController < ApplicationController
	include CurrentCart
	# Feed sidebar's cart to avoid loading an uninitialized one
	before_action :set_cart
	# callback invoked before index() invocation
	before_action :count_catalog_visits, only: %i[ index ]

	def index
		@products = Product.order(:title)
	end

	private

	def count_catalog_visits
		if session[:counter].nil?  # key in 'session' object
			session[:counter] = 1  # key/value pair serialized and encrypted in Rails'session cookie
		else
			session[:counter] += 1
		end
	end
end
