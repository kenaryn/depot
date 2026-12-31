class ProductsController < ApplicationController
	before_action :set_product, only: %i[ show edit update destroy ]

	# GET /products or /products.json
	def index
		@products = Product.all
	end

	# GET /products/1 or /products/1.json
	def show
	end

	# GET /products/new
	def new
		@product = Product.new
	end

	# GET /products/1/edit
	def edit
	end

	# POST /products or /products.json
	def create
		@product = Product.new(product_params)

		respond_to do |format|
			if @product.save
				format.html { redirect_to @product, notice: "Product successfully created." }
				format.json { render :show, status: :created, location: @product }
			else
				format.html { render :new, status: :unprocessable_content }
				format.json { render json: @product.errors, status: :unprocessable_content }
			end
		end
	end

	# PATCH/PUT /products/1 or /products/1.json
	def update
		respond_to do |format|
			if @product.update(product_params)
				format.html { redirect_to @product, notice: "Product successfully updated.", status: :see_other }
				format.json { render :show, status: :ok, location: @product }
				# Broadcast the HTML for a product every time an update is made
				@product.broadcast_replace_later_to "store/products", partial: "store/product"  # arguments: canal, partial
			else
				format.html { render :edit, status: :unprocessable_content }
				format.json { render json: @product.errors, status: :unprocessable_content }
			end
		end
	end

	# DELETE /products/1 or /products/1.json
	def destroy
		respond_to do |format|
			# destroy() without a bang to return either true or false
			# destroy!() would raise an exception if destruction fails in stead of returning false, therefore the else clause would never be evaluated
			if @product.destroy
				format.html { redirect_to products_path, notice: "Product successfully destroyed.", status: :see_other }
				format.json { head :no_content }
			else
				format.html { redirect_to products_path, alert: "Cannot delete because that product is currently present in a customer's cart.", status: :see_other }
				format.json { render json: @product.errors, status: :unprocessable_content }
			end
		end
	end

	private
		# Use callbacks to share common setup or constraints between actions.
		def set_product
			@product = Product.find(params.expect(:id))
		end

		# Only allow a list of trusted parameters through.
		def product_params
			params.expect(product: [ :title, :description, :image, :price ])
		end
end
