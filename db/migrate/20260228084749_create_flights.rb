class CreateFlights < ActiveRecord::Migration[8.1]
  def change
    create_table :flights do |t|
      t.references :airline, null: false, foreign_key: true
      t.string :number, null: false
      t.references :origin_airport, null: false, foreign_key: { to_table: :airports }
      t.references :destination_airport, null: false, foreign_key: { to_table: :airports }

      t.timestamps
    end

    add_index :flights, [ :airline_id, :number ], unique: true
  end
end
