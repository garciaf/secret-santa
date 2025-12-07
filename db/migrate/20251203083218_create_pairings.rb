class CreatePairings < ActiveRecord::Migration[8.1]
  def change
    create_table :pairings do |t|
      t.references :exchange, null: false, foreign_key: true
      t.references :giver, null: false, foreign_key: { to_table: :participants }
      t.references :receiver, null: false, foreign_key: { to_table: :participants }
      t.boolean :message_sent, default: false

      t.timestamps
    end
  end
end
