class CreateDropProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :drop_products do |t|
      t.references :drop, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true

      t.timestamps
    end

    add_index :drop_products, [:drop_id, :product_id], unique: true
  end
end
