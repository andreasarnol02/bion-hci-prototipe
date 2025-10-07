class Admin::DashboardController < Admin::BaseController
  def index
    @stats = {
      total_restaurants: Restaurant.count,
      total_users: User.count,
      total_admin_users: AdminUser.active.count,
      total_reservations: Reservation.count,
      total_reviews: Review.count,
      pending_reservations: Reservation.where(status: "pending").count,
      recent_reservations: Reservation.includes(:user, :restaurant).recent.limit(5),
      recent_reviews: Review.includes(:user, :restaurant).recent.limit(5),
      top_restaurants: Restaurant.joins(:reviews)
                                .group("restaurants.id")
                                .order("AVG(reviews.rating) DESC")
                                .limit(5)
    }
  end
end
