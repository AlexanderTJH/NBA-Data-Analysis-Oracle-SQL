/*
    1.Query:
    ALle TEAMS und deren durchschnittliche Spielergröße ausgeben
    , welche eine durchschnittliche Spielergröße von über 200 haben in der Season 2020.
*/

SELECT Team.team_id, Team.abbreviation, AVG(Player.player_height) AS avg_height
FROM Player JOIN TEAM ON Player.team_id = Team.team_id
WHERE Player.SEASON = 2020
GROUP BY Team.team_id, Team.abbreviation
HAVING AVG(player_height) > 200;

/*
    2.Query:
    Gebe alle Teams in denen LeBron James mehr als 100 gespielt Games 
    hat und gebe seine durchschnittliche Punkte pro Spiel
    und die Anzahl der gespielten Spiele aus in diesem Team aus.
*/

SELECT player.player_name, Team.TEAM_ID, Team.ABBREVIATION ,AVG(stats.ppg) AS avg_ppg, SUM(stats.games_played) AS total_games_played
FROM Player JOIN Stats on Player.player_id = Stats.player_id
JOIN Team on Player.team_id = Team.team_id
WHERE Player.player_name = 'LeBron James'
GROUP BY player.player_name, Team.team_id, Team.ABBREVIATION
HAVING SUM(stats.games_played) > 100;

/*
    3.Query:
    Die Anzahl der Spieler in jedem Team ausgeben, welche in der Season 2020 gespielt haben.
*/

SELECT Team.TEAM_ID, team.abbreviation, COUNT(Player.player_id) AS player_count
FROM Team JOIN Player ON team.team_id = Player.team_id
WHERE Player.season = 2020
GROUP BY team.abbreviation, Team.TEAM_ID
HAVING COUNT(player.player_id) >= 5;