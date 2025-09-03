class CreateItineraries < ActiveRecord::Migration[7.1]
  def change
    create_table :itineraries do |t|
      t.references :user, null: false, foreign_key: true
      t.string :destination, null: false
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.string :status, default: 'pending'
      t.text :preferences
      t.text :generated_content
      
      t.timestamps
    end
    
    add_index :itineraries, :status
    add_index :itineraries, :destination
  end
end
