class CreateDrops < ActiveRecord::Migration[8.1]
  def change
    create_table :drops do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.datetime :starts_at
      t.datetime :ends_at
      t.integer :status, null: false, default: 0
      t.boolean :featured, null: false, default: false

      t.timestamps
    end

    add_index :drops, :slug, unique: true
    add_index :drops, :status
    add_index :drops, :featured
    add_index :drops, :starts_at
  end
end
