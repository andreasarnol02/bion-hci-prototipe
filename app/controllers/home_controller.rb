class HomeController < ApplicationController
  def index
    @featured_restaurants = Restaurant.joins(:reviews)
                                     .group("restaurants.id")
                                     .having("AVG(reviews.rating) >= ?", 4.0)
                                     .order("AVG(reviews.rating) DESC")
                                     .limit(6)

    @popular_restaurants = Restaurant.joins(:reservations)
                                   .where(reservations: { created_at: 1.week.ago.. })
                                   .group("restaurants.id")
                                   .order("COUNT(reservations.id) DESC")
                                   .limit(6)

    @recent_restaurants = Restaurant.order(created_at: :desc).limit(6)

    @cuisine_types = Restaurant.distinct.pluck(:cuisine_type).compact.sort
  end
end
