CREATE OR REPLACE TRIGGER after_insert_games
AFTER INSERT ON Game
FOR EACH ROW
BEGIN
    INSERT INTO participate (player_id, team_id, game_id, points, rebounds, assists)
    SELECT player_id, :NEW.home_team_id, :NEW.game_id, NULL, NULL, NULL
    FROM Player
    WHERE team_id = :NEW.home_team_id AND Player.season = :NEW.season;

    INSERT INTO participate (player_id, team_id, game_id, points, rebounds, assists)
    SELECT player_id, :NEW.visitor_team_id, :NEW.game_id, NULL, NULL, NULL
    FROM Player
    WHERE team_id = :NEW.visitor_team_id AND Player.season = :NEW.season;
END;
//

CREATE OR REPLACE TRIGGER after_insert_player
AFTER INSERT ON Player
FOR EACH ROW
BEGIN
    INSERT INTO Stats (player_id, ppg, rpg, apg, games_played)
    VALUES (:NEW.player_id, 0, 0, 0, 0);
END;
//

CREATE OR REPLACE TRIGGER after_update_participate
AFTER UPDATE ON participate
FOR EACH ROW
BEGIN
    UPDATE Stats
    SET ppg = (ppg * games_played + :NEW.points) / (games_played + 1),
    rpg = (rpg * games_played + :NEW.rebounds) / (games_played + 1),
    apg = (apg * games_played + :NEW.assists) / (games_played + 1),
    games_played = games_played + 1
    WHERE player_id = :NEW.player_id;
END;
//

CREATE OR REPLACE TRIGGER before_insert_stats
BEFORE INSERT ON Stats
FOR EACH ROW
BEGIN
    DELETE FROM Stats
    WHERE player_id = :NEW.player_id;
END;
//