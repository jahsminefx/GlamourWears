class CreateStoreSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :store_settings do |t|
      t.string :store_name, null: false, default: "Glamour Wears"
      t.text :address
      t.string :phone
      t.string :whatsapp
      t.text :opening_hours
      t.string :google_maps_link
      t.string :instagram_link
      t.string :tiktok_link
      t.text :pickup_instructions
      t.text :delivery_instructions
      t.string :meta_pixel_id
      t.string :tiktok_pixel_id
      t.string :google_analytics_id

      t.timestamps
    end
  end
end

