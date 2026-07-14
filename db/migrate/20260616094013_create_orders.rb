class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: true, foreign_key: true
      t.string :order_number, null: false
      t.string :customer_name, null: false
      t.string :customer_email, null: false
      t.string :customer_phone, null: false
      t.decimal :total_amount, precision: 10, scale: 2, null: false, default: 0
      t.integer :delivery_method, null: false, default: 0
      t.text :delivery_address
      t.string :pickup_code
      t.integer :payment_status, null: false, default: 0
      t.integer :order_status, null: false, default: 0

      t.timestamps
    end

    add_index :orders, :order_number, unique: true
    add_index :orders, :pickup_code, unique: true
    add_index :orders, :customer_email
    add_index :orders, :payment_status
    add_index :orders, :order_status
  end
end
