
-- Create Tables

-- Soccer_Club Table
CREATE TABLE Soccer_Club (
    club_id INT PRIMARY KEY AUTO_INCREMENT,
    club_name VARCHAR(100) NOT NULL,
    contact_club VARCHAR(100)
);

-- Coach Table
CREATE TABLE Coach (
    coach_id INT PRIMARY KEY AUTO_INCREMENT,
    coach_name VARCHAR(100) NOT NULL
);

-- Team Table
CREATE TABLE Team (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) NOT NULL,
    club_id INT,
    coach_id INT,
    FOREIGN KEY (club_id) REFERENCES Soccer_Club(club_id),
    FOREIGN KEY (coach_id) REFERENCES Coach(coach_id)
);

-- Player Table
CREATE TABLE Player (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

-- Insert Sample Data

-- Insert into Soccer_Club
INSERT INTO Soccer_Club (club_name, contact_club) VALUES 
('Red Warriors', 'contact@redwarriors.com'),
('Blue Knights', 'contact@blueknights.com');

-- Insert into Coach
INSERT INTO Coach (coach_name) VALUES 
('John Smith'),
('Emma Johnson');

-- Insert into Team
INSERT INTO Team (team_name, club_id, coach_id) VALUES 
('Red Strikers', 1, 1),
('Blue Defenders', 2, 2);

-- Insert into Player
INSERT INTO Player (first_name, last_name, age, team_id) VALUES 
('Alex', 'Taylor', 18, 1),
('Brian', 'Brown', 20, 1),
('Charlie', 'Johnson', 19, 2),
('David', 'Smith', 21, 2);
