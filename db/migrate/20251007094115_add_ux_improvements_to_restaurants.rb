class AddUxImprovementsToRestaurants < ActiveRecord::Migration[8.0]
  def change
    add_column :restaurants, :minimum_order, :decimal
    add_column :restaurants, :deposit_required, :boolean
    add_column :restaurants, :deposit_amount, :decimal
    add_column :restaurants, :detailed_hours, :text
  end
end
