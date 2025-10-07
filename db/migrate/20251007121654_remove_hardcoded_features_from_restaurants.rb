class RemoveHardcodedFeaturesFromRestaurants < ActiveRecord::Migration[8.0]
  def change
    remove_column :restaurants, :wifi, :boolean
    remove_column :restaurants, :smoking_area, :boolean
    remove_column :restaurants, :kid_friendly, :boolean
    remove_column :restaurants, :wheelchair_accessible, :boolean
    remove_column :restaurants, :prayer_room, :boolean
    remove_column :restaurants, :halal, :boolean
    remove_column :restaurants, :vegan_options, :boolean
    remove_column :restaurants, :vegetarian_options, :boolean
    remove_column :restaurants, :gluten_free, :boolean
    remove_column :restaurants, :dairy_free, :boolean
    remove_column :restaurants, :nut_free, :boolean
  end
end
