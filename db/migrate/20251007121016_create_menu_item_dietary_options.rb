class CreateMenuItemDietaryOptions < ActiveRecord::Migration[8.0]
  def change
    create_table :menu_item_dietary_options do |t|
      t.references :menu_item, null: false, foreign_key: true
      t.references :dietary_option, null: false, foreign_key: true

      t.timestamps
    end
  end
end
