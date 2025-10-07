class RemoveDietaryColumnsFromMenuItems < ActiveRecord::Migration[8.0]
  def change
    remove_column :menu_items, :halal, :boolean
    remove_column :menu_items, :vegan, :boolean
    remove_column :menu_items, :vegetarian, :boolean
    remove_column :menu_items, :gluten_free, :boolean
    remove_column :menu_items, :dairy_free, :boolean
    remove_column :menu_items, :nut_free, :boolean
  end
end
