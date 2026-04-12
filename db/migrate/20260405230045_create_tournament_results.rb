class CreateTournamentResults < ActiveRecord::Migration[8.1]
  def change
    create_table :tournament_results do |t|
      t.references :player, null: false, foreign_key: true
      t.string :tournament_name
      t.integer :placement
      t.integer :points
      t.date :event_date

      t.timestamps
    end
  end
end
