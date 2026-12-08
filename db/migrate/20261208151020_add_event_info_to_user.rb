class AddEventInfoToUser < ActiveRecord::Migration[8.1]
  def change
    add_foreign_key :events, :users, column: :host_id, primary_key: :id
    add_foreign_key :events, :users, column: :guest_id, primary_key: :id
  end
end
