class CreateDietaryOptions < ActiveRecord::Migration[8.0]
  def change
    create_table :dietary_options do |t|
      t.string :name
      t.text :description
      t.string :color
      t.boolean :active

      t.timestamps
    end
  end
end
