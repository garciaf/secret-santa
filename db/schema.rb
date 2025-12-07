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

ActiveRecord::Schema[8.1].define(version: 2025_12_03_083218) do
  create_table "exchanges", force: :cascade do |t|
    t.boolean "active"
    t.decimal "budget_max"
    t.decimal "budget_min"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "year"
  end

  create_table "pairings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "exchange_id", null: false
    t.integer "giver_id", null: false
    t.boolean "message_sent", default: false
    t.integer "receiver_id", null: false
    t.datetime "updated_at", null: false
    t.index ["exchange_id"], name: "index_pairings_on_exchange_id"
    t.index ["giver_id"], name: "index_pairings_on_giver_id"
    t.index ["receiver_id"], name: "index_pairings_on_receiver_id"
  end

  create_table "participants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "exchange_id", null: false
    t.text "gift_preferences"
    t.string "name"
    t.datetime "updated_at", null: false
    t.string "whatsapp_number"
    t.index ["exchange_id"], name: "index_participants_on_exchange_id"
  end

  add_foreign_key "pairings", "exchanges"
  add_foreign_key "pairings", "participants", column: "giver_id"
  add_foreign_key "pairings", "participants", column: "receiver_id"
  add_foreign_key "participants", "exchanges"
end
