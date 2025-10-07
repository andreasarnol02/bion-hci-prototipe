class CreateRestaurantFeatures < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurant_features do |t|
      t.string :name
      t.text :description
      t.string :icon
      t.string :color
      t.string :category
      t.boolean :active

      t.timestamps
    end
  end
end
