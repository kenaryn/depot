require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
	setup do
		@product = products(:ruby)
		@image = fixture_file_upload("lorem-ipsum.jpg", "image/jpeg")
		@title = "My book title #{SecureRandom.uuid}"
	end

	test "should get index" do
		get products_url
		assert_response :success
	end

	test "should get new" do
		get new_product_url
		assert_response :success
	end

	test "should create product" do
		assert_difference("Product.count") do
			post products_url, params: { product: { description: @product.description, price: @product.price, title: @title, image: @image } }
		end

		assert_redirected_to product_url(Product.last)
	end

	test "should show product" do
		get product_url(@product)
		assert_response :success
	end

	test "should get edit" do
		get edit_product_url(@product)
		assert_response :success
	end

	test "should update product" do
		patch product_url(@product), params: { product: { description: @product.description, price: @product.price, title: @title, image: @image } }
		assert_redirected_to product_url(@product)
	end

	test "should destroy a product without line_items" do
		assert_difference("Product.count", -1) do
			delete product_url(products(:pragprog))
		end

		assert_redirected_to products_url
	end

	test "should get index and display every product" do
		get store_index_url

		assert_response :success
		assert_dom "h1", text: "Your Pragmatic Catalog"
		assert_dom "nav a", minimum: 4

		products = Product.order(:title).to_a

		assert_equal 3, products.count  # test DB actually holds 3 products
		assert_dom "main ul > li", count: 3  # rendered HTML page actually displays 3 products
		assert_dom "main ul > li img", count: 3   # ... and 3 images

		assert_dom "main ul > li h2", text: "Programming Ruby", count: 1
		assert_dom "main ul > li h2", text: "Agile Web Development with Rails", count: 1
		assert_dom "main ul > li h2", text: "The Pragmatic Programmer", count: 1

		assert_dom "main ul > li p", text: "MyText", count: 2
		assert_dom "main ul > li p", text: "Your journey to mastery, 20th anniversary edition (2nd edition)", count: 1

		assert_dom "main ul > li div.mt-3 span.price", text: "€43.95", count: 1
		assert_dom "main ul > li div.mt-3 span.price", text: "€39.95", count: 1
		assert_dom "main ul > li div.mt-3 span.price", text: "€39.99", count: 1
	end

	test "should not destroy a product with line_items" do
		# test pass if a 'RecordNotDestroyed' exception is raised
		# 0. assert_raises() starts to listen the expression within its block
		assert_raises ActiveRecord::RecordNotDestroyed do
			# The HTTP request is executed as follows:
			# 1. fetch 'rails' product in fixture
			# 2. generate URL /products/:id
			# 3. send a HTTP DELETE request to this URL
			# 4. this request triggers destroy() action from 'products_controller'
			delete product_url(products(:rails))
		  # 5. assert_raises capture the exception and validates the test
		end

		assert Product.exists?(products(:rails).id)
	end
end
