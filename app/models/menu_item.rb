class MenuItem < ApplicationRecord
  belongs_to :restaurant
  has_many :menu_item_dietary_options, dependent: :destroy
  has_many :dietary_options, through: :menu_item_dietary_options

  has_one_attached :image

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :description, length: { maximum: 500 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true

  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :with_dietary_option, ->(option_name) { joins(:dietary_options).where(dietary_options: { name: option_name, active: true }) }

  def dietary_tags
    dietary_options.active.pluck(:name)
  end

  def dietary_tags_with_colors
    dietary_options.active.pluck(:name, :color).map { |name, color| { name: name, color: color } }
  end

  def formatted_price
    "$#{price.to_f}"
  end

  def has_dietary_option?(option_name)
    dietary_options.active.exists?(name: option_name)
  end
end
