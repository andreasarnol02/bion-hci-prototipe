class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_restaurant, only: [ :create ]
  before_action :set_review, only: [ :destroy ]

  def create
    @review = @restaurant.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      flash[:success] = t("reviews.created_successfully")
      redirect_to restaurant_path(@restaurant)
    else
      @pagy_reviews, @reviews = pagy(@restaurant.reviews.includes(:user).recent, items: 10)
      @menu_items = @restaurant.menu_items.includes(image_attachment: :blob)
      @menu_categories = @menu_items.distinct.pluck(:category).compact.sort
      @is_favorited = current_user.favorites.exists?(restaurant: @restaurant)
      @available_dates = generate_available_dates
      @new_review = @review

      render "restaurants/show", status: :unprocessable_entity
    end
  end

  def destroy
    @restaurant = @review.restaurant

    if @review.user == current_user
      @review.destroy
      flash[:success] = t("reviews.deleted_successfully")
    else
      flash[:alert] = t("reviews.access_denied")
    end

    redirect_to restaurant_path(@restaurant)
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def set_review
    @review = Review.find(params[:id])
  end

  def review_params
    params.require(:review).permit(:rating, :title, :content, :visit_date)
  end

  def generate_available_dates
    dates = []
    7.times do |i|
      date = Date.current + i.days
      dates << {
        date: date,
        formatted: date.strftime("%A, %B %d"),
        available: true
      }
    end
    dates
  end
end
