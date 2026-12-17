require "test_helper"

class ProductTest < ActiveSupport::TestCase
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

	def new_product(filename, content_type)
		Product.new(
			title: "My book title",
			description: "My book is super!",
			price: 1
		).tap do |product|  # tap into a chain method to perform operations on intermediate results within the chain
			product.image.attach(io: File.open("test/fixtures/files/#{filename}"), filename:, content_type:)
	  end
	end

	test "image url" do
		product = new_product("lorem-ipsum.jpg", "image/jpg")
		assert product.valid?

		product = new_product("Anatolia_ancient_regions.svg", "image/svg+xml")
		pp product.valid?
		pp product.image.content_type
		pp product.errors.full_messages  # return full error messages in a array

		assert_not product.valid?, "image/svg+xml must be invalid"  # msg printed by Minitest when the assertion fails
		assert_includes product.errors[:image], "must be a GIF, JPG, JPEG or PNG image"
	end
end
