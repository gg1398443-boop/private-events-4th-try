class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :location
      t.date :date
      t.belongs_to :host
      t.belongs_to :guest

      t.timestamps
    end
  end
end
