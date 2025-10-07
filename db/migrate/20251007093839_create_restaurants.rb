class CreateRestaurants < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.text :description
      t.string :address
      t.string :phone
      t.string :email
      t.string :website
      t.decimal :latitude
      t.decimal :longitude
      t.string :cuisine_type
      t.integer :price_range
      t.decimal :rating
      t.string :hours_monday
      t.string :hours_tuesday
      t.string :hours_wednesday
      t.string :hours_thursday
      t.string :hours_friday
      t.string :hours_saturday
      t.string :hours_sunday
      t.integer :capacity
      t.boolean :wifi
      t.boolean :smoking_area
      t.boolean :kid_friendly
      t.boolean :wheelchair_accessible
      t.boolean :prayer_room
      t.boolean :halal
      t.boolean :vegan_options
      t.boolean :vegetarian_options
      t.boolean :gluten_free
      t.boolean :dairy_free
      t.boolean :nut_free

      t.timestamps
    end
  end
end
