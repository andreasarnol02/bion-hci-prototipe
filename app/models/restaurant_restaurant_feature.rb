class RestaurantRestaurantFeature < ApplicationRecord
  belongs_to :restaurant
  belongs_to :restaurant_feature

  validates :restaurant_id, uniqueness: { scope: :restaurant_feature_id }
end
