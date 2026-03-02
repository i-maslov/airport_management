class CreateCheckInAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :check_in_assignments do |t|
      t.references :flight_instance, null: false, foreign_key: true
      t.references :check_in_counter, null: false, foreign_key: true
      t.datetime :active_from, null: false
      t.datetime :active_to, null: false

      t.timestamps
    end

    add_index :check_in_assignments, [:check_in_counter_id, :active_from, :active_to], name: 'index_check_in_assignments_on_counter_and_time'
  end
end
