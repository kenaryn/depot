require "test_helper"

class ProductTest < ActiveSupport::TestCase
	# directive loads the fixture data matching the given model name
	# `products` table will be emptied out then populated using test/fixture/products.yml in storage/test.sqlite3
	fixtures :products

	test "product's attributes must not be empty" do
		product = Product.new

		assert product.invalid?  # returns true if errors are added, false otherwise
		assert product.errors[:title].any?  # returns error's object that hold information about attribute's error messages
		assert product.errors[:description].any?  # is there any error associated with the `description` attribute?
		assert product.errors[:image].any?
		assert product.errors[:price].any?
	end

	test "product's price must be positive" do
		product = Product.new(title: "My book title", description: "Super book")
		product.image.attach(io: File.open("test/fixtures/files/lorem-ipsum.jpg"), filename: "lorem-ipsum.jpg", content_type: "image/jpeg")

		product.price = -1
		assert product.invalid?
		assert_equal [ "must be greater than or equal to 0.01" ], product.errors[:price]

		product.price = 0
		assert product.invalid?
		assert_equal [ "must be greater than or equal to 0.01" ], product.errors[:price]

		product.price = 1
		assert product.valid?
	end

	def new_product(filename, content_type, title: "My book title")  # optional named parameters after mandatory ones
		Product.new(
			title:,  # abridged form
			description: "My book is super!",
			price: 1
		).tap do |product|  # tap into a chain method to perform operations on intermediate results within the chain
			product.image.attach(io: File.open("test/fixtures/files/#{filename}"), filename:, content_type:)
	  end
	end

	test "product's image must have an acceptable content type" do
		product = new_product("lorem-ipsum.jpg", "image/jpeg")
		assert product.valid?

		product = new_product("Anatolia_ancient_regions.svg", "image/svg+xml")
		# pp product.valid?
		# pp product.image.content_type
		# pp product.errors.full_messages  # return full error messages in a array

		assert_not product.valid?, "image/svg+xml must be invalid"  # msg printed by Minitest when the assertion fails
		assert_includes product.errors[:image], "must be a GIF, JPG, PNG or AVIF image"
	end

	test "product is not valid without a unique title" do
		product = Product.new(title: products(:pragprog).title, description: "Amazing!", price: 3)
		product.image.attach(io: File.open("test/fixtures/files/lorem-ipsum.jpg"), filename: "lorem-ipsum.jpg", content_type: "image/jpeg")

		assert product.invalid?
		# Extract built-in error message table to avoid having to hardcoding it
		assert_equal [ I18n.translate("errors.messages.taken") ], product.errors[:title]
	end

	test "product's title must be at least 10 characters long" do
		product = new_product("rails.png", "image/png", title: "Too short")

		assert_not product.valid?
		assert_equal [ "is too short (minimum is 10 characters)" ], product.errors[:title]

	 # exact limit must be valid
		product.title = 1234567890
		assert product.valid?
	end

	test "raises an exception while referenced by a line item" do
		assert_raises ActiveRecord::RecordNotDestroyed do
			products(:rails).destroy!
		end
	end
end
