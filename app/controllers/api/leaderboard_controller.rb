class Api::LeaderboardController < ApplicationController
  def index
    leaderboard = Player
      .left_joins(:tournament_results)
      .select("players.*, COALESCE(SUM(tournament_results.points), 0) AS total_points")
      .group("players.id")
      .order("total_points DESC")

    render json: leaderboard.as_json(methods: :total_points)
  end
end
