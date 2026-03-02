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

ActiveRecord::Schema[8.1].define(version: 2026_03_02_113330) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "aircrafts", force: :cascade do |t|
    t.bigint "airline_id", null: false
    t.datetime "created_at", null: false
    t.string "model"
    t.string "registration_number"
    t.datetime "updated_at", null: false
    t.index ["airline_id"], name: "index_aircrafts_on_airline_id"
    t.index ["registration_number"], name: "index_aircrafts_on_registration_number", unique: true
  end

  create_table "airlines", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_airlines_on_code", unique: true
  end

  create_table "airports", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_airports_on_code", unique: true
  end

  create_table "baggages", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "tag_number", null: false
    t.bigint "ticket_id", null: false
    t.datetime "updated_at", null: false
    t.decimal "weight_kg", null: false
    t.index ["tag_number"], name: "index_baggages_on_tag_number", unique: true
    t.index ["ticket_id"], name: "index_baggages_on_ticket_id"
  end

  create_table "boarding_passes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "ticket_id", null: false
    t.datetime "updated_at", null: false
    t.index ["ticket_id"], name: "index_boarding_passes_on_ticket_id"
  end

  create_table "bookings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "passenger_id", null: false
    t.string "pnr", null: false
    t.datetime "updated_at", null: false
    t.index ["passenger_id"], name: "index_bookings_on_passenger_id"
    t.index ["pnr"], name: "index_bookings_on_pnr", unique: true
  end

  create_table "check_in_assignments", force: :cascade do |t|
    t.datetime "active_from"
    t.datetime "active_to"
    t.bigint "check_in_counter_id", null: false
    t.datetime "created_at", null: false
    t.bigint "flight_instance_id", null: false
    t.datetime "updated_at", null: false
    t.index ["check_in_counter_id", "active_from", "active_to"], name: "index_check_in_assignments_on_counter_and_time"
    t.index ["check_in_counter_id"], name: "index_check_in_assignments_on_check_in_counter_id"
    t.index ["flight_instance_id"], name: "index_check_in_assignments_on_flight_instance_id"
  end

  create_table "check_in_counters", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.bigint "terminal_id", null: false
    t.datetime "updated_at", null: false
    t.index ["terminal_id", "code"], name: "index_check_in_counters_on_terminal_id_and_code", unique: true
    t.index ["terminal_id"], name: "index_check_in_counters_on_terminal_id"
  end

  create_table "flight_instances", force: :cascade do |t|
    t.datetime "actual_arrival_at"
    t.datetime "actual_departure_at"
    t.bigint "aircraft_id", null: false
    t.datetime "created_at", null: false
    t.bigint "flight_id", null: false
    t.datetime "scheduled_arrival_at", null: false
    t.datetime "scheduled_departure_at", null: false
    t.string "status", default: "scheduled", null: false
    t.datetime "updated_at", null: false
    t.index ["aircraft_id"], name: "index_flight_instances_on_aircraft_id"
    t.index ["flight_id"], name: "index_flight_instances_on_flight_id"
  end

  create_table "flights", force: :cascade do |t|
    t.bigint "airline_id", null: false
    t.datetime "created_at", null: false
    t.bigint "destination_airport_id", null: false
    t.string "number", null: false
    t.bigint "origin_airport_id", null: false
    t.datetime "updated_at", null: false
    t.index ["airline_id", "number"], name: "index_flights_on_airline_id_and_number", unique: true
    t.index ["airline_id"], name: "index_flights_on_airline_id"
    t.index ["destination_airport_id"], name: "index_flights_on_destination_airport_id"
    t.index ["origin_airport_id"], name: "index_flights_on_origin_airport_id"
  end

  create_table "gate_assignments", force: :cascade do |t|
    t.datetime "active_from"
    t.datetime "active_to"
    t.datetime "created_at", null: false
    t.bigint "flight_instance_id", null: false
    t.bigint "gate_id", null: false
    t.datetime "updated_at", null: false
    t.index ["flight_instance_id"], name: "index_gate_assignments_on_flight_instance_id"
    t.index ["gate_id", "active_from", "active_to"], name: "index_gate_assignments_on_gate_and_time"
    t.index ["gate_id"], name: "index_gate_assignments_on_gate_id"
  end

  create_table "gates", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.bigint "terminal_id", null: false
    t.datetime "updated_at", null: false
    t.index ["terminal_id", "code"], name: "index_gates_on_terminal_id_and_code", unique: true
    t.index ["terminal_id"], name: "index_gates_on_terminal_id"
  end

  create_table "passengers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "document_number", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.datetime "updated_at", null: false
    t.index ["document_number"], name: "index_passengers_on_document_number", unique: true
  end

  create_table "seats", force: :cascade do |t|
    t.bigint "aircraft_id", null: false
    t.string "cabin_class"
    t.datetime "created_at", null: false
    t.string "seat_number"
    t.datetime "updated_at", null: false
    t.index ["aircraft_id"], name: "index_seats_on_aircraft_id"
    t.index ["seat_number", "aircraft_id"], name: "index_seats_on_seat_number_and_aircraft_id", unique: true
  end

  create_table "terminals", force: :cascade do |t|
    t.bigint "airport_id", null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["airport_id", "code"], name: "index_terminals_on_airport_id_and_code", unique: true
    t.index ["airport_id"], name: "index_terminals_on_airport_id"
  end

  create_table "tickets", force: :cascade do |t|
    t.bigint "booking_id", null: false
    t.boolean "checked_in", default: false, null: false
    t.datetime "created_at", null: false
    t.bigint "flight_instance_id", null: false
    t.bigint "seat_id", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id"], name: "index_tickets_on_booking_id"
    t.index ["flight_instance_id", "seat_id"], name: "index_tickets_on_flight_instance_id_and_seat_id", unique: true
    t.index ["flight_instance_id"], name: "index_tickets_on_flight_instance_id"
    t.index ["seat_id"], name: "index_tickets_on_seat_id"
  end

  add_foreign_key "aircrafts", "airlines"
  add_foreign_key "baggages", "tickets"
  add_foreign_key "boarding_passes", "tickets"
  add_foreign_key "bookings", "passengers"
  add_foreign_key "check_in_assignments", "check_in_counters"
  add_foreign_key "check_in_assignments", "flight_instances"
  add_foreign_key "check_in_counters", "terminals"
  add_foreign_key "flight_instances", "aircrafts"
  add_foreign_key "flight_instances", "flights"
  add_foreign_key "flights", "airlines"
  add_foreign_key "flights", "airports", column: "destination_airport_id"
  add_foreign_key "flights", "airports", column: "origin_airport_id"
  add_foreign_key "gate_assignments", "flight_instances"
  add_foreign_key "gate_assignments", "gates"
  add_foreign_key "gates", "terminals"
  add_foreign_key "seats", "aircrafts"
  add_foreign_key "terminals", "airports"
  add_foreign_key "tickets", "bookings"
  add_foreign_key "tickets", "flight_instances"
  add_foreign_key "tickets", "seats"
end
