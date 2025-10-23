class AddDownPaymentToRestaurants < ActiveRecord::Migration[8.0]
  def change
    add_column :restaurants, :requires_down_payment, :boolean, default: false, null: false
    add_column :restaurants, :down_payment_amount, :decimal, precision: 10, scale: 2
    add_column :restaurants, :down_payment_type, :string, default: 'fixed'

    add_index :restaurants, :requires_down_payment
  end
end
