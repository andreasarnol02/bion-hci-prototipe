class Restaurant < ApplicationRecord
  # FriendlyId for SEO-friendly URLs
  extend FriendlyId
  friendly_id :name, use: :slugged

  has_many :reservations, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :menu_items, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorited_by_users, through: :favorites, source: :user
  has_many :restaurant_restaurant_features, dependent: :destroy
  has_many :restaurant_features, through: :restaurant_restaurant_features

  has_many_attached :images

  geocoded_by :address
  after_validation :geocode, if: :will_save_change_to_address?

  validates :name, presence: true, length: { minimum: 2, maximum: 200 }
  validates :description, presence: true, length: { minimum: 10, maximum: 2000 }
  validates :address, presence: true
  validates :phone, presence: true, format: { with: /\A[\+]?[0-9][\d\s\-\(\)]{7,15}\z/ }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :cuisine_type, presence: true
  validates :price_range, inclusion: { in: 1..4 }
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
  validates :capacity, numericality: { greater_than: 0 }

  scope :by_cuisine, ->(cuisine) { where(cuisine_type: cuisine) if cuisine.present? }
  scope :by_price_range, ->(range) { where(price_range: range) if range.present? }
  scope :by_rating, ->(min_rating) { where("rating >= ?", min_rating) if min_rating.present? }
  scope :with_feature, ->(feature_name) { joins(:restaurant_features).where(restaurant_features: { name: feature_name, active: true }) }
  scope :with_capacity, ->(min_capacity) { where("capacity >= ?", min_capacity) if min_capacity.present? }

  def average_rating
    reviews.average(:rating)&.round(1) || 0
  end

  def total_reviews
    reviews.count
  end

  def price_range_symbol
    "$" * price_range
  end

  def open_now?
    current_time = Time.current
    day_of_week = current_time.strftime("%A").downcase
    hours = send("hours_#{day_of_week}")

    return false if hours.blank? || hours.downcase.include?("closed")

    # Parse hours format like "09:00-22:00"
    if hours.match(/(\d{2}:\d{2})-(\d{2}:\d{2})/)
      open_time = Time.parse($1)
      close_time = Time.parse($2)
      current_time_only = Time.parse(current_time.strftime("%H:%M"))

      current_time_only.between?(open_time, close_time)
    else
      false
    end
  rescue
    false
  end

  def hours_for_day(day)
    send("hours_#{day.downcase}")
  end

  def weekly_hours
    %w[monday tuesday wednesday thursday friday saturday sunday].map do |day|
      { day: day.capitalize, hours: hours_for_day(day) }
    end
  end

  # Dynamic feature methods
  def feature_names
    restaurant_features.active.pluck(:name)
  end

  def features_by_category
    restaurant_features.active.group_by(&:category)
  end

  def has_feature?(feature_name)
    restaurant_features.active.exists?(name: feature_name)
  end

  def amenity_features
    restaurant_features.active.by_category("amenity")
  end

  def dietary_features
    restaurant_features.active.by_category("dietary")
  end

  def accessibility_features
    restaurant_features.active.by_category("accessibility")
  end

  def service_features
    restaurant_features.active.by_category("service")
  end

  def down_payment_required?
    requires_down_payment == true && down_payment_amount.present? && down_payment_amount > 0
  end

  def formatted_down_payment
    return nil unless down_payment_required?

    case down_payment_type
    when "percentage"
      "#{down_payment_amount}% of total bill"
    when "fixed"
      "IDR #{down_payment_amount.to_i.to_s.reverse.gsub(/(\d{3})(?=.)/, '\1,').reverse}"
    else
      "IDR #{down_payment_amount.to_i.to_s.reverse.gsub(/(\d{3})(?=.)/, '\1,').reverse}"
    end
  end

  def calculate_down_payment_amount(estimated_total = nil)
    return 0 unless down_payment_required?

    case down_payment_type
    when "percentage"
      return 0 unless estimated_total.present?
      (estimated_total * down_payment_amount / 100).round(2)
    when "fixed"
      down_payment_amount
    else
      down_payment_amount
    end
  end
end
