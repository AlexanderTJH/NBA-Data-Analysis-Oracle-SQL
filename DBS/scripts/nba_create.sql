-- Team table
CREATE TABLE Team (
   team_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1) PRIMARY KEY,
   abbreviation VARCHAR2(255) NOT NULL,
   founding_year NUMBER,
   
   CHECK (founding_year > 0 AND founding_year <= 2025)
);

-- Player table
CREATE TABLE Player (
   player_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1) PRIMARY KEY,
   player_name VARCHAR2(255) NOT NULL,
   age NUMBER,
   player_height NUMBER,
   season NUMBER,
   team_id NUMBER,

   CONSTRAINT chk_player_age CHECK (age >= 0),
   CONSTRAINT fk_player_team FOREIGN KEY (team_id) REFERENCES Team (team_id)
   ON DELETE SET NULL
);

-- Stats table
CREATE TABLE Stats (
   player_id NUMBER,
   games_played NUMBER,
   ppg NUMBER,
   rpg NUMBER,
   apg NUMBER,
   
   PRIMARY KEY (player_id),
   CONSTRAINT fk_stats_player FOREIGN KEY (player_id) REFERENCES Player (player_id)
   ON DELETE CASCADE
);

-- Arena table
CREATE TABLE Arena (
   arena_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1) PRIMARY KEY,
   team_id NUMBER,
   arena_name VARCHAR2(255) NOT NULL,
   capacity NUMBER,

   CONSTRAINT fk_arena_team FOREIGN KEY (team_id) REFERENCES Team (team_id)
   ON DELETE SET NULL
);

-- Games table
CREATE TABLE Game (
   game_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1) PRIMARY KEY,
   season NUMBER,
   home_team_id NUMBER,
   visitor_team_id NUMBER,
   game_type VARCHAR2(255),

   --CONSTRAINT chk_game_type CHECK (LOWER(game_type) IN ('regular', 'playoff')),
   CONSTRAINT fk_home_team FOREIGN KEY (home_team_id) REFERENCES Team (team_id)
   ON DELETE SET NULL,
   CONSTRAINT fk_visitor_team FOREIGN KEY (visitor_team_id) REFERENCES Team (team_id)
   ON DELETE SET NULL
);

-- participate table
CREATE TABLE participate (
   player_id NUMBER,
   team_id NUMBER,
   game_id NUMBER,
   points NUMBER,
   rebounds NUMBER, 
   assists NUMBER,
   
   PRIMARY KEY (player_id, team_id, game_id),
   CONSTRAINT fk_participate_player FOREIGN KEY (player_id) REFERENCES Player (player_id)
   ON DELETE CASCADE,
   CONSTRAINT fk_participate_team FOREIGN KEY (team_id) REFERENCES Team (team_id)
   ON DELETE CASCADE,
   CONSTRAINT fk_participate_game FOREIGN KEY (game_id) REFERENCES Game (game_id)
   ON DELETE CASCADE
);

-- mentor table
CREATE TABLE mentor (
   mentor NUMBER,
   mentee NUMBER,
   
   CONSTRAINT fk_mentee FOREIGN KEY (mentee) REFERENCES Player (player_id)
   ON DELETE CASCADE,
   CONSTRAINT fk_mentor FOREIGN KEY (mentor) REFERENCES Player (player_id)
   ON DELETE CASCADE
);

COMMIT;