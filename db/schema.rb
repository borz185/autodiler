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

ActiveRecord::Schema[8.1].define(version: 2026_05_31_020724) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_admin_comments", force: :cascade do |t|
    t.bigint "author_id"
    t.string "author_type"
    t.text "body"
    t.datetime "created_at", null: false
    t.string "namespace"
    t.bigint "resource_id"
    t.string "resource_type"
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_active_admin_comments_on_author"
    t.index ["namespace"], name: "index_active_admin_comments_on_namespace"
    t.index ["resource_type", "resource_id"], name: "index_active_admin_comments_on_resource"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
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
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "cars", force: :cascade do |t|
    t.string "availability", default: "в наличии", null: false
    t.string "body_type", null: false
    t.string "brand", default: "Mercedes-Benz", null: false
    t.string "color", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.decimal "discount_price", precision: 10, scale: 2
    t.string "drive_type", null: false
    t.decimal "engine_volume", precision: 3, scale: 1
    t.jsonb "features", default: {}
    t.string "fuel_type", null: false
    t.integer "horsepower", null: false
    t.string "image_url"
    t.jsonb "images", default: []
    t.boolean "is_active", default: true
    t.string "model", null: false
    t.decimal "price", precision: 10, scale: 2, null: false
    t.string "status", default: "доступен"
    t.string "transmission", null: false
    t.datetime "updated_at", null: false
    t.integer "view_count", default: 0
    t.string "vin", null: false
    t.integer "year", null: false
    t.index ["availability"], name: "index_cars_on_availability"
    t.index ["brand"], name: "index_cars_on_brand"
    t.index ["is_active"], name: "index_cars_on_is_active"
    t.index ["model"], name: "index_cars_on_model"
    t.index ["vin"], name: "index_cars_on_vin", unique: true
  end

  create_table "promotions", force: :cascade do |t|
    t.bigint "car_id"
    t.datetime "created_at", null: false
    t.text "description"
    t.decimal "discount_amount", precision: 10, scale: 2
    t.integer "discount_percent"
    t.date "end_date"
    t.string "image_url"
    t.boolean "is_active", default: true
    t.integer "position", default: 0
    t.date "start_date"
    t.string "title", null: false
    t.string "type_promotion", default: "акция"
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_promotions_on_car_id"
    t.index ["end_date"], name: "index_promotions_on_end_date"
    t.index ["is_active"], name: "index_promotions_on_is_active"
    t.index ["position"], name: "index_promotions_on_position"
    t.index ["start_date"], name: "index_promotions_on_start_date"
  end

  create_table "requests", force: :cascade do |t|
    t.text "admin_comment"
    t.date "appointment_date"
    t.time "appointment_time"
    t.bigint "car_id"
    t.string "car_model_text"
    t.datetime "created_at", null: false
    t.string "email"
    t.text "message"
    t.string "name", null: false
    t.string "phone", null: false
    t.string "preferred_contact_time"
    t.string "purchase_intent"
    t.string "request_type", null: false
    t.string "service_type"
    t.string "source", default: "website"
    t.string "status", default: "new", null: false
    t.datetime "updated_at", null: false
    t.index ["appointment_date"], name: "index_requests_on_appointment_date"
    t.index ["car_id"], name: "index_requests_on_car_id"
    t.index ["created_at"], name: "index_requests_on_created_at"
    t.index ["email"], name: "index_requests_on_email"
    t.index ["phone"], name: "index_requests_on_phone"
    t.index ["request_type"], name: "index_requests_on_request_type"
    t.index ["status"], name: "index_requests_on_status"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "promotions", "cars"
  add_foreign_key "requests", "cars"
end
