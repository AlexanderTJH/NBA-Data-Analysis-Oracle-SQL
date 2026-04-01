-- stored procedure update
CREATE OR REPLACE PROCEDURE procedure_update_player_age(
    p_player_id IN NUMBER,
    p_age IN NUMBER
) AS
BEGIN
    IF p_age <= 0 THEN
        dbms_output.put_line('Age cannot smaller than 0.');
        RETURN;
    END IF;

    UPDATE Player
    SET age = p_age
    WHERE player_id = p_player_id;

    IF SQL%ROWCOUNT > 0 THEN
        dbms_output.put_line('Player age has been changed.');
    ELSE
        dbms_output.put_line('Player record does not exist.');
  END IF;
END;
/

-- stored procedure delete
CREATE OR REPLACE PROCEDURE procedure_delete_participate(
    p_player_id IN NUMBER,
    p_team_id IN NUMBER,
    p_game_id IN NUMBER
) AS
BEGIN
    DELETE FROM participate
    WHERE player_id = p_player_id AND team_id = p_team_id AND game_id = p_game_id;

    IF SQL%ROWCOUNT > 0 THEN
        dbms_output.put_line('Participate record has been deleted.');
    ELSE
        dbms_output.put_line('Participate record does not exist.');
  END IF;
END;
/