class CreateExchanges < ActiveRecord::Migration[8.1]
  def change
    create_table :exchanges do |t|
      t.string :name
      t.decimal :budget_min
      t.decimal :budget_max
      t.integer :year
      t.boolean :active

      t.timestamps
    end
  end
end
