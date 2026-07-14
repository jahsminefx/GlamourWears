# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_19_090000) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.integer "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.integer "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "drop_products", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "drop_id", null: false
    t.integer "product_id", null: false
    t.datetime "updated_at", null: false
    t.index ["drop_id", "product_id"], name: "index_drop_products_on_drop_id_and_product_id", unique: true
    t.index ["drop_id"], name: "index_drop_products_on_drop_id"
    t.index ["product_id"], name: "index_drop_products_on_product_id"
  end

  create_table "drops", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.datetime "ends_at"
    t.boolean "featured", default: false, null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "starts_at"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["featured"], name: "index_drops_on_featured"
    t.index ["slug"], name: "index_drops_on_slug", unique: true
    t.index ["starts_at"], name: "index_drops_on_starts_at"
    t.index ["status"], name: "index_drops_on_status"
  end

  create_table "order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "order_id", null: false
    t.integer "product_id"
    t.string "product_name", null: false
    t.decimal "product_price", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "quantity", default: 1, null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["product_id"], name: "index_order_items_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "customer_email", null: false
    t.string "customer_name", null: false
    t.string "customer_phone", null: false
    t.text "delivery_address"
    t.integer "delivery_method", default: 0, null: false
    t.string "order_number", null: false
    t.integer "order_status", default: 0, null: false
    t.integer "payment_status", default: 0, null: false
    t.string "pickup_code"
    t.decimal "total_amount", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["customer_email"], name: "index_orders_on_customer_email"
    t.index ["order_number"], name: "index_orders_on_order_number", unique: true
    t.index ["order_status"], name: "index_orders_on_order_status"
    t.index ["payment_status"], name: "index_orders_on_payment_status"
    t.index ["pickup_code"], name: "index_orders_on_pickup_code", unique: true
    t.index ["user_id"], name: "index_orders_on_user_id"
  end

  create_table "payments", force: :cascade do |t|
    t.decimal "amount", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.string "gateway", null: false
    t.integer "order_id", null: false
    t.datetime "paid_at"
    t.json "raw_response", default: {}
    t.string "reference", null: false
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_payments_on_order_id"
    t.index ["reference"], name: "index_payments_on_reference", unique: true
    t.index ["status"], name: "index_payments_on_status"
  end

  create_table "products", force: :cascade do |t|
    t.integer "category_id", null: false
    t.string "color"
    t.string "condition"
    t.datetime "created_at", null: false
    t.boolean "delivery_available", default: true, null: false
    t.text "description"
    t.boolean "featured", default: false, null: false
    t.string "material"
    t.text "measurements"
    t.string "name", null: false
    t.boolean "pickup_available", default: true, null: false
    t.decimal "price", precision: 10, scale: 2, default: "0.0", null: false
    t.boolean "published", default: false, null: false
    t.integer "quantity", default: 1, null: false
    t.datetime "reserved_until"
    t.string "size"
    t.string "sku"
    t.string "slug", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_products_on_category_id"
    t.index ["featured"], name: "index_products_on_featured"
    t.index ["published"], name: "index_products_on_published"
    t.index ["reserved_until"], name: "index_products_on_reserved_until"
    t.index ["sku"], name: "index_products_on_sku", unique: true
    t.index ["slug"], name: "index_products_on_slug", unique: true
    t.index ["status"], name: "index_products_on_status"
  end

  create_table "store_settings", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.text "delivery_instructions"
    t.string "google_analytics_id"
    t.string "google_maps_link"
    t.string "instagram_link"
    t.string "meta_pixel_id"
    t.text "opening_hours"
    t.string "phone"
    t.text "pickup_instructions"
    t.string "store_name", default: "Glamour Wears", null: false
    t.string "tiktok_link"
    t.string "tiktok_pixel_id"
    t.datetime "updated_at", null: false
    t.string "whatsapp"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.string "phone"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  create_table "vip_signups", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "discount_code", null: false
    t.string "email"
    t.string "name", null: false
    t.string "phone", null: false
    t.string "preferred_category", default: "All Drops", null: false
    t.datetime "updated_at", null: false
    t.index ["discount_code"], name: "index_vip_signups_on_discount_code", unique: true
    t.index ["email"], name: "index_vip_signups_on_email"
    t.index ["phone"], name: "index_vip_signups_on_phone"
    t.index ["preferred_category"], name: "index_vip_signups_on_preferred_category"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "drop_products", "drops"
  add_foreign_key "drop_products", "products"
  add_foreign_key "order_items", "orders"
  add_foreign_key "order_items", "products"
  add_foreign_key "orders", "users"
  add_foreign_key "payments", "orders"
  add_foreign_key "products", "categories"
end

