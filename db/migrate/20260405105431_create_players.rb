class CreatePlayers < ActiveRecord::Migration[8.1]
  def change
    create_table :players do |t|
      t.string :gamer_tag
      t.string :game
      t.string :main
      t.string :region

      t.timestamps
    end
  end
end
