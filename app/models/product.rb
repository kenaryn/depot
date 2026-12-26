class Product < ApplicationRecord
	has_one_attached :image
	has_many :line_items
	before_destroy :ensure_not_referenced_by_any_line_item
	after_commit -> { broadcast_refresh_later_to "products" }  # Active Job

	# MINIMUM_TITLE_LENGTH = 10

	validates :title, :description, :image, presence: true  # standard Rails validator
	validates :price, numericality: { greater_than_or_equal_to: 0.01 }
	validates :title, uniqueness: true
	validates :title, length: { minimum: 10 },
		allow_blank: true  # avoid cumulating non-present titles already dealt with a previous validation
	validate :acceptable_image
	# validate :acceptable_title_length

	def acceptable_image
		return unless image.attached?  # checks for the condition not to be true

		acceptable_types = [ "image/gif", "image/jpeg", "image/png", "image/AVIF" ]
		unless acceptable_types.include?(image.content_type)
			errors.add(:image, "must be a GIF, JPG, PNG or AVIF image")
		end
	end

	private

	def ensure_not_referenced_by_any_line_item
		# hook method called before Rails attempts to destroy a row in the DB
		unless line_items.empty?
			errors.add(:base, "Product still referenced in a line item")
			throw :abort  # row will not be destroyed
		end
	end

# 	private
# 	def acceptable_title_length
# 		# guards clauses
# 		return if title.blank?  # preserves validation based on title's presence and avoid calling nil.length
# 		return if title.length >= MINIMUM_TITLE_LENGTH
#
# 		# At this point, only applies to titles which are present but too short
# 		errors.add(:title, "must be at least #{MINIMUM_TITLE_LENGTH} characters")
# 	end
end
