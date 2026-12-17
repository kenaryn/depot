class Product < ApplicationRecord
	has_one_attached :image
	after_commit -> { broadcast_refresh_later_to "products" }  # Active Job

	validates :title, :description, :image, presence: true  # standard Rails validator
	validates :price, numericality: { greater_than_or_equal_to: 0.01 }
	validates :title, uniqueness: true
	validate :acceptable_image

	def acceptable_image
		return unless image.attached?  # checks for the condition not to be true

		acceptable_types = [ "image/gif", "image/jpeg", "image/jpg", "image/png" ]
		unless acceptable_types.include?(image.content_type)
			errors.add(:image, "must be a GIF, JPG, JPEG or PNG image")
		end
	end
end
