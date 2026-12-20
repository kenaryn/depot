class StoreController < ApplicationController
	# callback invoked before index() invocation
	before_action :count_catalog_visit, only: %i[ index ]

	def index
		@products = Product.order(:title)
	end

	private

	def count_catalog_visit
		# if action_name == "index"  # made useless due to the callback
		if session[:counter].nil?
			session[:counter] = 1
		else
			session[:counter] += 1
		end
	end
end
