class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.references :reservation, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.string :currency, default: 'IDR', null: false
      t.string :payment_method, null: false
      t.string :payment_gateway, null: false
      t.string :transaction_id, null: false
      t.string :status, default: 'pending', null: false
      t.text :gateway_response
      t.datetime :paid_at
      t.timestamps
    end

    add_index :payments, :transaction_id, unique: true
    add_index :payments, :status
    add_index :payments, :payment_gateway
    add_index :payments, [ :reservation_id, :user_id ]
  end
end
