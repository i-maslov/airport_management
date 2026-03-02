class MoveCheckedInToTicket < ActiveRecord::Migration[8.1]
  def change
    remove_column :boarding_passes, :checked_in, :boolean, default: false, null: false

    add_column :tickets, :checked_in, :boolean, default: false, null: false
  end
end
