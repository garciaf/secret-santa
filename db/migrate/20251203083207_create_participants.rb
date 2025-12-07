class CreateParticipants < ActiveRecord::Migration[8.1]
  def change
    create_table :participants do |t|
      t.string :name
      t.string :whatsapp_number
      t.text :gift_preferences
      t.references :exchange, null: false, foreign_key: true

      t.timestamps
    end
  end
end
