# frozen_string_literal: true

class RestaurantCardComponent < ApplicationComponent
  def initialize(restaurant:, show_favorite: false, current_user: nil)
    @restaurant = restaurant
    @show_favorite = show_favorite
    @current_user = current_user
  end

  private

  attr_reader :restaurant, :show_favorite, :current_user

  def is_favorited?
    return false unless current_user && show_favorite
    current_user.favorites.exists?(restaurant: restaurant)
  end

  def restaurant_image
    if restaurant.images.attached?
      restaurant.images.first
    else
      nil
    end
  end

  def status_badge_variant
    restaurant.open_now? ? :success : :danger
  end

  def status_text
    restaurant.open_now? ? t("restaurants.open_now") : t("restaurants.closed_now", default: "Closed")
  end

  def dietary_tags
    tags = []
    tags << { text: t("restaurants.halal"), variant: :success } if restaurant.has_feature?("Halal Certified")
    tags << { text: t("restaurants.vegan"), variant: :success } if restaurant.has_feature?("Vegan Menu")
    tags << { text: t("restaurants.vegetarian"), variant: :info } if restaurant.has_feature?("Vegetarian Options")
    tags << { text: t("restaurants.gluten_free"), variant: :warning } if restaurant.has_feature?("Gluten-Free Options")
    tags
  end

  def facility_tags
    tags = []
    tags << { text: t("restaurants.kid_friendly"), variant: :primary } if restaurant.has_feature?("Kid Friendly")
    tags << { text: t("restaurants.wifi"), variant: :secondary } if restaurant.has_feature?("WiFi")
    tags << { text: t("restaurants.prayer_room"), variant: :primary } if restaurant.has_feature?("Prayer Room")
    tags
  end

  def all_tags
    (dietary_tags + facility_tags).first(4) # Limit to 4 tags to avoid clutter
  end
end
