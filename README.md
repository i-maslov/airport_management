# README

# Airport Management System (Ruby on Rails)

This is a domain model implementation of an **Airport Management System** built with **Ruby on Rails**.  
It focuses on data modeling, relationships, validations, and business rules for airports, airlines, flights, and passengers.  
UI, controllers, and views are intentionally out of scope.

## Ruby version
- Ruby 3.4.8

## Ruby on Rails version
- Rails 8.1.2

## System dependencies
- PostgreSQL (for database)
- Bundler (for managing gems)

## Configuration
- Clone the repository
- Run `bundle install` to install dependencies
- Configure database credentials in `config/database.yml`

### PostgreSQL database setup

default: &default
  adapter: postgresql
  encoding: unicode
  host: localhost
  username: postgres
  password: 1131
  port: 5432
  pool: 5

development:
  <<: *default
  database: airport_dev

test:
  <<: *default
  database: airport_test

## Database creation
- rails db:create
- rails db:migrate

## Models and relationships

- **Airport**
    - `has_many :terminals`
    - `has_many :departing_flights, class_name: "Flight", foreign_key: "origin_airport_id"`
    - `has_many :arriving_flights, class_name: "Flight", foreign_key: "destination_airport_id"`

- **Terminal**
    - `belongs_to :airport`
    - `has_many :gates`
    - `has_many :check_in_counters`

- **Gate**
    - `belongs_to :terminal`
    - `has_many :gate_assignments`

- **CheckInCounter**
    - `belongs_to :terminal`
    - `has_many :check_in_assignments`

- **Airline**
    - `has_many :aircrafts`
    - `has_many :flights`

- **Aircraft**
    - `belongs_to :airline`
    - `has_many :seats`
    - `has_many :flight_instances`

- **Flight**
    - `belongs_to :airline`
    - `belongs_to :origin_airport, class_name: "Airport"`
    - `belongs_to :destination_airport, class_name: "Airport"`
    - `has_many :flight_instances`

- **FlightInstance**
    - `belongs_to :flight`
    - `belongs_to :aircraft`
    - `has_many :gate_assignments`
    - `has_many :check_in_assignments`
    - **Status**: `scheduled, boarding, departed, arrived, delayed, cancelled`

- **Passenger**
    - `has_many :bookings`
    - Must have: `first_name`, `last_name`, `document_number`

- **Booking**
    - `belongs_to :passenger`
    - `has_many :tickets`
    - Identified by a globally unique **PNR (Passenger Name Record)**

- **Ticket**
    - `belongs_to :booking`
    - `belongs_to :flight_instance`
    - `belongs_to :seat`
    - `has_one :boarding_pass`
    - `has_many :baggages`
    - `checked_in` (boolean) — true if the ticket is checked in
    - Seat cannot be assigned to more than one Ticket per FlightInstance
    - Provides a public method `check_in!` to register the ticket

- **Seat**
    - `belongs_to :aircraft`
    - `has_one :ticket`
    - `seat_number` unique per aircraft
    - `cabin_class` in `[economy, business, first]`

- **BoardingPass**
    - `belongs_to :ticket`
    - Cannot exist unless ticket is checked in and seat is assigned

- **Baggage**
    - `belongs_to :ticket`
    - `weight_kg` > 0 and ≤ 26
    - `tag_number` globally unique

- **GateAssignment**
    - `belongs_to :flight_instance`
    - `belongs_to :gate`
    - Time-based validation to prevent overlapping assignments

- **CheckInAssignment**
    - `belongs_to :flight_instance`
    - `belongs_to :check_in_counter`
    - Time-based validation to prevent overlapping assignments

## Business rules and validations

- Terminal.code: unique per airport
- Gate.code: unique per terminal
- CheckInCounter.code: unique per terminal
- Seat.seat_number: unique per aircraft
- Seat.cabin_class: inclusion in [economy, business, first]
- Flight.number: unique per airline
- FlightInstance.status: [scheduled, boarding, departed, arrived, delayed, cancelled]
- FlightInstance: scheduled_arrival_at must be after scheduled_departure_at
- FlightInstance: actual_departure_at and actual_arrival_at cannot be earlier than scheduled times
- GateAssignment & CheckInAssignment: cannot overlap in time
- Booking PNR: globally unique
- Passenger: must have first_name, last_name, document_number
- Ticket: seat cannot be assigned to multiple tickets on the same FlightInstance
- BoardingPass: requires seat assignment and checked-in ticket
- Baggage: weight > 0 and <= 25 kg, tag_number unique
