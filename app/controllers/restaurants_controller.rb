class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: [ :show, :favorite, :unfavorite, :available_times ]

  def index
    @restaurants = Restaurant.includes(:reviews, images_attachments: :blob)

    # Apply search
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @restaurants = @restaurants.where(
        "name LIKE ? COLLATE NOCASE OR description LIKE ? COLLATE NOCASE OR cuisine_type LIKE ? COLLATE NOCASE OR address LIKE ? COLLATE NOCASE",
        search_term, search_term, search_term, search_term
      )
    end

    # Apply filters
    @restaurants = apply_filters(@restaurants)

    # Apply location-based search if coordinates provided
    if params[:latitude].present? && params[:longitude].present?
      # Use a simpler distance calculation for SQLite compatibility
      user_lat = params[:latitude].to_f
      user_lng = params[:longitude].to_f

      # Simple bounding box search (approximately 50km radius)
      lat_range = 0.45 # roughly 50km in degrees
      lng_range = 0.45

      @restaurants = @restaurants.where(
        latitude: (user_lat - lat_range)..(user_lat + lat_range),
        longitude: (user_lng - lng_range)..(user_lng + lng_range)
      ).order(
        Arel.sql("
          ABS(latitude - #{user_lat}) + ABS(longitude - #{user_lng}) ASC,
          name ASC
        ")
      )
    end

    # Sorting
    case params[:sort]
    when "rating"
      @restaurants = @restaurants.joins(:reviews).group("restaurants.id").order("AVG(reviews.rating) DESC")
    when "price_low"
      @restaurants = @restaurants.order(:price_range)
    when "price_high"
      @restaurants = @restaurants.order(price_range: :desc)
    when "newest"
      @restaurants = @restaurants.order(created_at: :desc)
    else
        @restaurants = @restaurants.order(:name)
    end

      @pagy, @restaurants = pagy(@restaurants, items: 12)

    # For filters
    @cuisine_types = Restaurant.distinct.pluck(:cuisine_type).compact.sort
    @price_ranges = [
      { value: 1, label: "$" },
      { value: 2, label: "$$" },
      { value: 3, label: "$$$" },
      { value: 4, label: "$$$$" }
    ]
  end

  def show
    @pagy_reviews, @reviews = pagy(@restaurant.reviews.includes(:user).recent, items: 10)
    @new_review = Review.new
    @menu_items = @restaurant.menu_items.includes(:dietary_options, image_attachment: :blob).order(:category, :name)
    @menu_categories = @menu_items.distinct.pluck(:category).compact.sort

    # Check if current user has favorited this restaurant
    @is_favorited = logged_in? && current_user.favorites.exists?(restaurant: @restaurant)

    # Get available time slots for today and next 7 days
    @available_dates = generate_available_dates
  end

  def favorite
    return redirect_to new_user_session_path unless user_signed_in?

    current_user.favorites.find_or_create_by(restaurant: @restaurant)

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace("favorite-#{@restaurant.id}", partial: "restaurants/favorite_button", locals: { restaurant: @restaurant, current_user: current_user }) }
      format.json { render json: { status: "favorited" } }
    end
  end

  def unfavorite
    return redirect_to new_user_session_path unless user_signed_in?

    current_user.favorites.find_by(restaurant: @restaurant)&.destroy

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace("favorite-#{@restaurant.id}", partial: "restaurants/favorite_button", locals: { restaurant: @restaurant, current_user: current_user }) }
      format.json { render json: { status: "unfavorited" } }
    end
  end

  def available_times
    date = Date.parse(params[:date]) rescue Date.current
    @available_times = generate_available_times_for_date(date)

    render partial: "reservations/time_slots"
  end

  private

  def set_restaurant
    @restaurant = Restaurant.friendly.find(params[:id])
  end

  def apply_filters(restaurants)
    # Get permitted filter parameters
    filter_params = params.permit(:cuisine, :price_range, :min_rating, :min_capacity, :wifi, :kid_friendly,
                                  :wheelchair_accessible, :prayer_room, :halal, :vegan_options,
                                  :vegetarian_options, :gluten_free, :open_now)

    # Cuisine filter
    restaurants = restaurants.by_cuisine(filter_params[:cuisine]) if filter_params[:cuisine].present?

    # Price range filter
    restaurants = restaurants.by_price_range(filter_params[:price_range]) if filter_params[:price_range].present?

    # Rating filter
    restaurants = restaurants.by_rating(filter_params[:min_rating]) if filter_params[:min_rating].present?

    # Capacity filter
    restaurants = restaurants.with_capacity(filter_params[:min_capacity]) if filter_params[:min_capacity].present?

    # Feature filters (using dynamic restaurant features)
    restaurants = restaurants.with_feature("WiFi") if filter_params[:wifi] == "1"
    restaurants = restaurants.with_feature("Kid Friendly") if filter_params[:kid_friendly] == "1"
    restaurants = restaurants.with_feature("Wheelchair Accessible") if filter_params[:wheelchair_accessible] == "1"
    restaurants = restaurants.with_feature("Prayer Room") if filter_params[:prayer_room] == "1"
    restaurants = restaurants.with_feature("Halal Certified") if filter_params[:halal] == "1"
    restaurants = restaurants.with_feature("Vegan Menu") if filter_params[:vegan_options] == "1"
    restaurants = restaurants.with_feature("Vegetarian Options") if filter_params[:vegetarian_options] == "1"
    restaurants = restaurants.with_feature("Gluten-Free Options") if filter_params[:gluten_free] == "1"

    # Open now filter
    if filter_params[:open_now] == "1"
      open_restaurant_ids = Restaurant.all.select(&:open_now?).map(&:id)
      restaurants = restaurants.where(id: open_restaurant_ids)
    end

    restaurants
  end

  def generate_available_dates
    dates = []
    7.times do |i|
      date = Date.current + i.days
      dates << {
        date: date,
        formatted: date.strftime("%A, %B %d"),
        available: true # This would be calculated based on restaurant capacity and existing reservations
      }
    end
    dates
  end

  def generate_available_times_for_date(date)
    # This would typically check existing reservations for the date
    # and return only available time slots
    times = []
    (10..22).each do |hour|
      [ 0, 30 ].each do |minute|
        time_str = sprintf("%02d:%02d", hour, minute)
        times << time_str
      end
    end
    times
  end
end
