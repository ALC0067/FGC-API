class Player < ApplicationRecord
  validates :gamer_tag, presence: true
  validates :game, presence: true
  validates :main, presence: true
  validates :region, presence: true

  has_many :tournament_results, dependent: :destroy

  def total_points
    self[:total_points] || tournament_results.sum(:points)
  end
end
