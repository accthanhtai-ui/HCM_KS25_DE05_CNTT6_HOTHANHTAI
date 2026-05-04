CREATE DATABASE  ESportsManagement;
USE ESportsManagement;
CREATE TABLE Team (
	team_id VARCHAR(10) PRIMARY KEY,
    team_name VARCHAR(200) NOT NULL,
    team_nation VARCHAR(150) NOT NULL UNIQUE,
    team_owver VARCHAR(150),
    team_yearEstablish INT CHECK(team_yearEstablish >= 1900) NOT NULL
);
CREATE TABLE Player(
	pl_id VARCHAR(10) PRIMARY KEY,
    pl_name VARCHAR(200) NOT NULL,
    pl_nickname VARCHAR(200) DEFAULT 'NO NICK NAME',
    pl_position ENUM('MID','TOP','BOT','SUPORT','JUNGLER'),
    pl_wage DECIMAL(15,2) CHECK(pl_wage >= 0)
);
CREATE TABLE Matchs(
	match_id VARCHAR(10) PRIMARY KEY,
    match_timeStart DATETIME UNIQUE,
    match_ratio VARCHAR(5)
);
CREATE TABLE Match_Statistic(
	ms_id  VARCHAR(10) PRIMARY KEY,
    ms_idPlayer VARCHAR(10),
    ms_kills INT CHECK(ms_kills >= 0),
    ms_deaths INT CHECK(ms_deaths >= 0),
    ms_assists INT CHECK(ms_assists >= 0),
    ms_idMatch VARCHAR(10),
    CONSTRAINT FOREIGN KEY (ms_idPlayer) REFERENCES Player(pl_id),
    CONSTRAINT FOREIGN KEY (ms_idMatch) REFERENCES Matchs(match_id)
);
-- them cot giai thuong
ALTER TABLE Matchs
ADD COLUMN prize DECIMAL(15,2) CHECK(prize >= 0);
-- doi cot quocc gia thanh khu vuc
ALTER TABLE Team
RENAME COLUMN team_nation TO team_area;
-- viet cau lenh xoa bang
DROP TABLE Match_Statistic;
DROP TABLE Matchs;

INSERT INTO Team (team_id,team_name,team_area,team_owver,team_yearEstablish) VALUES
('PC01','TEAM A','VN','HLV A',2006),
('PC02','TEAM B','CAMPUCHIA','HLV B',2007),
('PC03','TEAM C','LAOS','HLV C',2008),
('PC04','TEAM D','CHINA','HLV D',2009),
('PC05','TEAM E','FRANCE',NULL,2010);

INSERT INTO Player (pl_id,pl_name,pl_nickname,pl_position,pl_wage) VALUES
('CUTE01','Peter',NULL,'MID',15000000),
('CUTE02','Merry','sang','TOP',17000000),
('CUTE03','Hao','haosua','BOT',18000000),
('CUTE04','Duy','duy ruou de','SUPORT',15000000),
('CUTE05','Tai',NULL,'JUNGLER',15000000);

INSERT INTO Player (pl_id,pl_name,pl_nickname,pl_position,pl_wage) VALUES
('CUTE06','A',NULL,'MID',55000000),
('CUTE07','B','sang','TOP',56000000),
('CUTE08','C','haosua','BOT',57000000),
('CUTE09','D','duy ruou de','SUPORT',58000000),
('CUTE10','E',NULL,'JUNGLER',59000000);

INSERT INTO Matchs(match_id,match_timeStart,match_ratio) VALUES
('MS01','2025-01-01 19:00:00','3:0'),
('MS02','2025-01-02 19:00:00','3:1'),
('MS03','2025-01-03 19:00:00','3:2'),
('MS04','2025-01-04 19:00:00','3:3'),
('MS05','2025-01-05 19:00:00','3:4');
INSERT INTO Matchs(match_id,match_timeStart,match_ratio) VALUES
('MS07','2025-01-06 19:00:00','3:7');
INSERT INTO Match_Statistic(ms_id,ms_idPlayer,ms_kills,ms_deaths,ms_assists,ms_idMatch) VALUES
('MSS01','CUTE01',6,5,4,'MS01'),
('MSS02','CUTE02',1,2,3,'MS02'),
('MSS03','CUTE03',5,5,4,'MS03'),
('MSS04','CUTE04',3,5,4,'MS04'),
('MSS05','CUTE05',5,5,5,'MS05');
INSERT INTO Match_Statistic(ms_id,ms_idPlayer,ms_kills,ms_deaths,ms_assists,ms_idMatch) VALUES
('MS-007','CUTE05',5,5,5,'MS07');

SET SQL_SAFE_UPDATES = 0;

UPDATE Player
SET pl_wage = pl_wage * 1.2
WHERE pl_position = 'JUNGLER';

-- Delete: Xóa thông tin những đội tuyển không có thông tin về Chu so huu (Giá trị là NULL).
DELETE FROM Team
WHERE Team_owver IS NULL;
-- Tìm tất cả các tuyển thủ có mức lương nằm trong khoảng từ 50 triệu đến 150 triệu.
SELECT * FROM Player
WHERE pl_wage >= 50000000 AND pl_wage <= 150000000;
-- Liệt kê danh sách các trận đấu có mã trận là 'MS_007'.
SELECT * FROM Match_Statistic
WHERE ms_id = 'MS-007';
-- TÌM DANH SÁCH PLAYER LÀ CẦU THỦ VIỆT NAM


