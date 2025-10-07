class DietaryOption < ApplicationRecord
  has_many :menu_item_dietary_options, dependent: :destroy
  has_many :menu_items, through: :menu_item_dietary_options

  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 50 }
  validates :color, presence: true, format: { with: /\A#[0-9A-Fa-f]{6}\z/, message: "must be a valid hex color" }

  scope :active, -> { where(active: true) }

  before_validation :set_defaults

  private

  def set_defaults
    self.active = true if active.nil?
    self.color = "#10B981" if color.blank? # Default green color
  end
end
