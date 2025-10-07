class CreateMenuItems < ActiveRecord::Migration[8.0]
  def change
    create_table :menu_items do |t|
      t.references :restaurant, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.decimal :price
      t.string :category
      t.boolean :halal
      t.boolean :vegan
      t.boolean :vegetarian
      t.boolean :gluten_free
      t.boolean :dairy_free
      t.boolean :nut_free

      t.timestamps
    end
  end
end
