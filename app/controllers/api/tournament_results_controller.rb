class Api::TournamentResultsController < ApplicationController
  def index
    tournament_results = TournamentResult.all
    render json: tournament_results
  end

  def create
    tournament_result = TournamentResult.new(tournament_result_params)

    if tournament_result.save
      render json: tournament_result, status: :created
    else
      render json: { errors: tournament_result.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def tournament_result_params
    params.require(:tournament_result).permit(
      :player_id,
      :tournament_name,
      :placement,
      :points,
      :event_date
    )
  end
end
