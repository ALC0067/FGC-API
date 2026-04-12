player1 = Player.find_by(gamer_tag: "GamerGod69")
player2 = Player.find_by(gamer_tag: "Allidar")

TournamentResult.create!(
  player: player1,
  tournament_name: "Guam Weekly #1",
  placement: 1,
  points: 100,
  event_date: Date.new(2026, 4, 1)
)

TournamentResult.create!(
  player: player2,
  tournament_name: "Guam Weekly #1",
  placement: 2,
  points: 70,
  event_date: Date.new(2026, 4, 1)
)

TournamentResult.create!(
  player: player1,
  tournament_name: "Island Clash",
  placement: 2,
  points: 70,
  event_date: Date.new(2026, 4, 5)
)

TournamentResult.create!(
  player: player2,
  tournament_name: "Island Clash",
  placement: 1,
  points: 100,
  event_date: Date.new(2026, 4, 5)
)
