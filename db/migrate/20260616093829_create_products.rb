class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false, default: 0
      t.references :category, null: false, foreign_key: true
      t.string :size
      t.string :color
      t.string :material
      t.string :condition
      t.text :measurements
      t.string :sku
      t.integer :quantity, null: false, default: 1
      t.integer :status, null: false, default: 0
      t.boolean :pickup_available, null: false, default: true
      t.boolean :delivery_available, null: false, default: true
      t.boolean :featured, null: false, default: false
      t.boolean :published, null: false, default: false
      t.datetime :reserved_until

      t.timestamps
    end

    add_index :products, :slug, unique: true
    add_index :products, :sku, unique: true
    add_index :products, :status
    add_index :products, :published
    add_index :products, :featured
    add_index :products, :reserved_until
  end
end
