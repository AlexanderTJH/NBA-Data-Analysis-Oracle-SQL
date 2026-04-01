/*
    no need for inserting participate, stats data because trigger handels it
*/

-- Team data
INSERT INTO Team (team_name, founding_year) VALUES ('Warriors', 1946);
INSERT INTO Team (team_name, founding_year) VALUES ('Lakers', 1947);
INSERT INTO Team (team_name, founding_year) VALUES ('Celtics', 1946);
INSERT INTO Team (team_name, founding_year) VALUES ('Bulls', 1966);
INSERT INTO Team (team_name, founding_year) VALUES ('Heat', 1988);


-- Player data
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (1, 'Stephen Curry', 30, 'Point Guard');
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (1, 'Klay Thompson', 11, 'Shooting Guard');
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (2, 'LeBron James', 23, 'Small Forward');
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (3, 'Jayson Tatum', 0, 'Small Forward');
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (4, 'Zach LaVine', 8, 'Shooting Guard');
INSERT INTO Player (team_id, player_name, jersey_number, player_position) VALUES (5, 'Jimmy Butler', 22, 'Small Forward');


-- Manager data
INSERT INTO Manager (team_id, manager_name, age) VALUES (1, 'Bob Myers', 45);
INSERT INTO Manager (team_id, manager_name, age) VALUES (2, 'Rob Pelinka', 52);
INSERT INTO Manager (team_id, manager_name, age) VALUES (3, 'Brad Stevens', 47);
INSERT INTO Manager (team_id, manager_name, age) VALUES (4, 'Marc Eversley', 51);
INSERT INTO Manager (team_id, manager_name, age) VALUES (5, 'Andy Elisburg', 49);


-- Game data
INSERT INTO Games (home_team, away_team, game_date, game_location) VALUES (1, 2, TO_DATE('2024-01-10', 'YYYY-MM-DD'), 'Chase Center');
INSERT INTO Games (home_team, away_team, game_date, game_location) VALUES (3, 4, TO_DATE('2024-01-15', 'YYYY-MM-DD'), 'TD Garden');
INSERT INTO Games (home_team, away_team, game_date, game_location) VALUES (5, 1, TO_DATE('2024-01-20', 'YYYY-MM-DD'), 'Kaseya Center');
INSERT INTO Games (home_team, away_team, game_date, game_location) VALUES (2, 3, TO_DATE('2024-01-25', 'YYYY-MM-DD'), 'Crypto.com Arena');
INSERT INTO Games (home_team, away_team, game_date, game_location) VALUES (4, 5, TO_DATE('2024-01-30', 'YYYY-MM-DD'), 'United Center');


-- mentor data
INSERT INTO mentor (mentor, mentee) VALUES (3, 1);
INSERT INTO mentor (mentor, mentee) VALUES (3, 2);
INSERT INTO mentor (mentor, mentee) VALUES (5, 4);
INSERT INTO mentor (mentor, mentee) VALUES (6, 5);


COMMIT;