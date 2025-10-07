class MenuItemDietaryOption < ApplicationRecord
  belongs_to :menu_item
  belongs_to :dietary_option

  validates :menu_item_id, uniqueness: { scope: :dietary_option_id }
end
