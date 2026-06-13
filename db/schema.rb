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

ActiveRecord::Schema[8.0].define(version: 2026_06_11_005358) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "links", force: :cascade do |t|
    t.string "name", null: false
    t.string "target_url", null: false
    t.string "slug", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_links_on_slug", unique: true
  end

  create_table "visits", force: :cascade do |t|
    t.bigint "link_id", null: false
    t.string "visitor_key"
    t.text "user_agent"
    t.text "referrer"
    t.string "ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["link_id", "created_at"], name: "index_visits_on_link_id_and_created_at"
    t.index ["link_id"], name: "index_visits_on_link_id"
    t.index ["visitor_key"], name: "index_visits_on_visitor_key"
  end

  add_foreign_key "visits", "links"
end
