class CreateRestaurantRestaurantFeatures < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurant_restaurant_features do |t|
      t.references :restaurant, null: false, foreign_key: true
      t.references :restaurant_feature, null: false, foreign_key: true

      t.timestamps
    end
  end
end
