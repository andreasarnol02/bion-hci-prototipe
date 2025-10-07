class RestaurantFeature < ApplicationRecord
  has_many :restaurant_restaurant_features, dependent: :destroy
  has_many :restaurants, through: :restaurant_restaurant_features

  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 50 }
  validates :category, presence: true, inclusion: { in: %w[amenity dietary accessibility service] }
  validates :color, presence: true, format: { with: /\A#[0-9A-Fa-f]{6}\z/, message: "must be a valid hex color" }
  validates :icon, presence: true

  scope :active, -> { where(active: true) }
  scope :by_category, ->(category) { where(category: category) }

  before_validation :set_defaults

  private

  def set_defaults
    self.active = true if active.nil?
    self.color = "#10B981" if color.blank? # Default green color
    self.category = "amenity" if category.blank?
  end
end
