class CreatePayments < ActiveRecord::Migration[8.1]
  def change
    create_table :payments do |t|
      t.references :order, null: false, foreign_key: true
      t.string :gateway, null: false
      t.string :reference, null: false
      t.decimal :amount, precision: 10, scale: 2, null: false, default: 0
      t.string :status, null: false, default: "pending"
      t.datetime :paid_at
      t.json :raw_response, default: {}

      t.timestamps
    end

    add_index :payments, :reference, unique: true
    add_index :payments, :status
  end
end
