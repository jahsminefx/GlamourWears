class CreateVipSignups < ActiveRecord::Migration[8.1]
  def change
    create_table :vip_signups do |t|
      t.string :name, null: false
      t.string :email
      t.string :phone, null: false
      t.string :preferred_category, null: false, default: "All Drops"
      t.string :discount_code, null: false

      t.timestamps
    end

    add_index :vip_signups, :email
    add_index :vip_signups, :phone
    add_index :vip_signups, :preferred_category
    add_index :vip_signups, :discount_code, unique: true
  end
end
