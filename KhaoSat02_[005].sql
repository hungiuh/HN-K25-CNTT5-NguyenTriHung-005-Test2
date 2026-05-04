create database testdata;
use testdata;
create table teams(
team_id VARCHAR(5) primary key,
team_name VARCHAR(100) unique not null,
stadium VARCHAR(100) not null,
coach VARCHAR(100) not null,
market_value DECIMAL(15,2) not null check (market_value > 0) ,
`status` VARCHAR(20) default('Active')


);

create table players(
player_id VARCHAR(5) PRIMARY KEY, 
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    team_id  VARCHAR(5) NOT NULL,
    foreign key (team_id) references teams(team_id),
    salary DECIMAL(15,2) NOT NULL,
    birth_year INT
    
);

create table matches(
 match_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    home_team_id VARCHAR(5) NOT NULL, 
    away_team_id VARCHAR(5) NOT NULL, 
    match_date DATETIME NOT NULL, 
    ticket_sold INT, 
    FOREIGN KEY (home_team_id) REFERENCES teams(team_id),
    FOREIGN KEY (away_team_id) REFERENCES teams(team_id)


);

create table statistics (
 stat_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT, 
    match_id INT NOT NULL, 
    player_id VARCHAR(5) NOT NULL, 
    goals INT NOT NULL, 
    assists INT NOT NULL, 
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)


);

insert into teams
values
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');

insert into players
value
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);


insert into matches
value
(1, 'T01', 'T02', '2025-11-10 20:00:00', 55000), 
(2, 'T03', 'T04', '2025-11-12 18:30:00', 60000), 
(3, 'T05', 'T01', '2025-11-15 22:00:00', 40000), 
(4, 'T02', 'T03', '2025-12-01 21:00:00', 60000), 
(5, 'T04', 'T05', '2025-12-05 19:45:00', 75000), 
(6, 'T01', 'T03', '2025-12-10 20:00:00', 55000);

insert into statistics
value
(1, 1, 'P01', 2, 0),
(2, 1, 'P02', 1, 1), 
(3, 2, 'P03', 1, 0), 
(4, 3, 'P01', 1, 0),
(5, 3, 'P05', 0, 1);

SET SQL_SAFE_UPDATES = 0;
update teams set coach = 'Ruud van Nistelrooy' where team_id = 'T04';

UPDATE players SET salary = salary * 1.1 WHERE nationality = 'Anh';

delete from statistics where goals = 0 or assists = 0;

update temes set `status` = 'Relegated' where market_value < 900000000;

UPDATE matches SET ticket_sold = 0
WHERE ticket_sold IS NULL
  AND match_date >= '2025-11-01'
  AND match_date <= '2025-11-30';

select * from players
where salary between 200000 and 400000  ;


SELECT full_name, position FROM Players
WHERE full_name LIKE 'b%' OR full_name LIKE '% b%';

SELECT team_name, stadium FROM Teams
ORDER BY market_value DESC;

SELECT * FROM Players
ORDER BY birth_year DESC
LIMIT 3;

SELECT * from matches
where match_date between '2025-11-01' AND '2025-11-30';

SELECT team_name, stadium FROM teams
WHERE team_name LIKE 'man%' AND team_name LIKE '% city';

SELECT P.* FROM Players P
JOIN Statistics S ON P.player_id = S.player_id
WHERE S.goals BETWEEN 1 AND 3
GROUP BY P.player_id;

SELECT * FROM Teams
ORDER BY stadium ASC;