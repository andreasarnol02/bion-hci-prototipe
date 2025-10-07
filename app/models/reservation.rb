class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant

  validates :reservation_date, presence: true
  validates :reservation_time, presence: true
  validates :party_size, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 20 }
  validates :status, inclusion: { in: %w[pending confirmed cancelled completed] }
  validate :reservation_date_cannot_be_in_the_past
  validate :party_size_within_restaurant_capacity

  before_create :generate_confirmation_code

  scope :upcoming, -> { where("reservation_date >= ?", Date.current) }
  scope :past, -> { where("reservation_date < ?", Date.current) }
  scope :recent, -> { order(created_at: :desc) }
  scope :by_status, ->(status) { where(status: status) if status.present? }

  def datetime
    DateTime.new(reservation_date.year, reservation_date.month, reservation_date.day,
                 reservation_time.hour, reservation_time.min)
  end

  def formatted_datetime
    datetime.strftime("%B %d, %Y at %I:%M %p")
  end

  private

  def reservation_date_cannot_be_in_the_past
    return unless reservation_date.present?

    if reservation_date < Date.current
      errors.add(:reservation_date, "cannot be in the past")
    elsif reservation_date == Date.current && reservation_time.present?
      reservation_datetime = Time.zone.parse("#{reservation_date} #{reservation_time}")
      if reservation_datetime < Time.current
        errors.add(:reservation_time, "cannot be in the past")
      end
    end
  end

  def party_size_within_restaurant_capacity
    return unless party_size.present? && restaurant.present?

    if party_size > restaurant.capacity
      errors.add(:party_size, "cannot exceed restaurant capacity of #{restaurant.capacity}")
    end
  end

  def generate_confirmation_code
    self.confirmation_code = SecureRandom.alphanumeric(8).upcase
  end
end
