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

ActiveRecord::Schema[8.0].define(version: 2026_12_04_000000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "contacts", force: :cascade do |t|
    t.string "nombre", limit: 120, null: false
    t.string "correo", limit: 200, null: false
    t.string "telefono", limit: 30
    t.text "mensaje", null: false
    t.jsonb "materiales", default: [], null: false
    t.string "submission_key", null: false
    t.string "request_digest", null: false
    t.string "delivery_status", default: "pending", null: false
    t.string "delivery_error"
    t.datetime "delivery_attempted_at"
    t.datetime "smtp_accepted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at", "id"], name: "index_contacts_on_created_at_and_id"
    t.index ["submission_key"], name: "index_contacts_on_submission_key", unique: true
    t.check_constraint "delivery_status::text = ANY (ARRAY['pending'::character varying, 'sending'::character varying, 'sent'::character varying, 'failed'::character varying, 'uncertain'::character varying]::text[])", name: "contacts_delivery_status"
  end
end
