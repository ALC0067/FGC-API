class Api::PlayersController < ApplicationController
  def index
    players = Player.all
    render json: players
  end

  def show
    player = Player.includes(:tournament_results).find(params[:id])

  render json: player.as_json(include: :tournament_results)
  end

  def create
    player = Player.new(player_params)

    if player.save
      render json: player, status: :created
    else
      render json: { errors: player.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    player = Player.find(params[:id])

    if player.update(player_params)
      render json: player
    else
      render json: { errors: player.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    player = Player.find(params[:id])
    player.destroy
    head :no_content
  end

  private

  def player_params
    params.require(:player).permit(:gamer_tag, :game, :main, :region)
  end
end
