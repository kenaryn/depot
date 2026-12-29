class LineItemsController < ApplicationController
	include CurrentCart
	before_action :set_cart, only: %i[ create ]
	before_action :set_line_item, only: %i[ show edit update destroy ]

	# GET /line_items or /line_items.json
	def index
		@line_items = LineItem.all
	end

	# GET /line_items/1 or /line_items/1.json
	def show
	end

	# GET /line_items/new
	def new
		@line_item = LineItem.new
	end

	# GET /line_items/1/edit
	def edit
	end

	# POST /line_items or /line_items.json
	def create
		product = Product.find(params[:product_id])  # use 'params' object to get :product_id parameter from the request
		@cart = set_cart
		@line_item = @cart.add_product(product)  # causes new relation to be built between @cart and 'product'

		respond_to do |format|
			if @line_item.save
				format.turbo_stream { @current_item = @line_item }
				# http 303: includes cart's adress in 'Location' header, then transmits a 'GET' request to display the store
				# The HTML response acts as a fallback solution in case JavaScript is disabled
				format.html { redirect_to store_index_url, notice: "Added to cart.", status: :see_other }
				format.json { render :show, status: :created, location: @line_item }  # http 201

				session[:counter] = 0
			else
				# render straightforwardly the template app/views/line_items/new.html.erb without loading any new URL
				format.html { render :new, status: :unprocessable_content, alert: "Could not add an non-existent product." }  # http status 422
				format.json { render json: @line_item.errors, status: :unprocessable_content }
			end
		end
	end

	# PATCH/PUT /line_items/1 or /line_items/1.json
	def update
		respond_to do |format|
			if @line_item.update(line_item_params)
				format.html { redirect_to @line_item.cart, notice: "Line item successfully updated.", status: :see_other } #  303
				format.json { render :show, status: :ok, location: @line_item }
			else
				format.html { render :edit, status: :unprocessable_content }
				format.json { render json: @line_item.errors, status: :unprocessable_content }
			end
		end
	end

	# DELETE /line_items/1 or /line_items/1.json
	def destroy
		respond_to do |format|
			if @line_item.destroy
				format.html { redirect_to store_index_url, notice: "Line item removed from the cart.", status: :see_other }
				format.json { head :no_content }  # http 204 without any response's body (thanks to head() method)
			else
				format.html { redirect_to store_index_url, alert: "Could not found that line item.", status: :see_other }  # :not_found will prevent URL redirection as it is not a redirection-based status (i.e. status 3XX)
				format.json { render json: @line_item.errors, status: :unprocessable_content }
			end
		end
	end

	private
		# Use callbacks to share common setup or constraints between actions.
		def set_line_item
			@line_item = LineItem.find(params.expect(:id))
		end

		# Only allow a list of trusted parameters through.
		def line_item_params
			params.expect(line_item: [ :product_id ])
		end
end
