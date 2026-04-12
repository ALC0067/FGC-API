class TournamentResult < ApplicationRecord
  belongs_to :player

  validates :tournament_name, presence: true
  validates :placement, presence: true
  validates :points, presence: true
end
