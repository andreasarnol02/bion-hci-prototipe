class Review < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :title, presence: true, length: { minimum: 5, maximum: 100 }
  validates :content, presence: true, length: { minimum: 10, maximum: 1000 }
  validates :visit_date, presence: true
  validate :visit_date_cannot_be_in_the_future
  validate :one_review_per_user_per_restaurant

  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) if rating.present? }
  scope :high_rated, -> { where("rating >= ?", 4) }

  after_create :update_restaurant_rating
  after_update :update_restaurant_rating
  after_destroy :update_restaurant_rating

  def formatted_visit_date
    visit_date.strftime("%B %Y")
  end

  def rating_stars
    "★" * rating + "☆" * (5 - rating)
  end

  private

  def visit_date_cannot_be_in_the_future
    return unless visit_date.present?

    if visit_date > Date.current
      errors.add(:visit_date, "cannot be in the future")
    end
  end

  def one_review_per_user_per_restaurant
    existing_review = Review.where(user: user, restaurant: restaurant)
    existing_review = existing_review.where.not(id: id) if persisted?

    if existing_review.exists?
      errors.add(:base, "You have already reviewed this restaurant")
    end
  end

  def update_restaurant_rating
    restaurant.update(rating: restaurant.reviews.average(:rating) || 0)
  end
end
