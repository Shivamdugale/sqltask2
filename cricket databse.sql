CREATE TABLE bcci (
    id INT PRIMARY KEY,
    president VARCHAR,
    headquarters VARCHAR,
    founded_year INT)

CREATE TABLE ipl (
    ipl_id INT PRIMARY KEY,
    season_year INT,
    sponsor VARCHAR(100),
    bcci_id INT,
    FOREIGN KEY (bcci_id) REFERENCES bcci(id)
);
CREATE TABLE team (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100),
    home_ground VARCHAR(100),
    ipl_id INT,
    FOREIGN KEY (ipl_id) REFERENCES ipl(ipl_id)
);

INSERT INTO bcci (id, president, headquarters, founded_year) VALUES
(1, 'Roger Binny', 'Mumbai', 1928),
(2, 'Sharad Pawar', 'Delhi', 2005),
(3, 'Shashank Manohar', 'Nagpur', 2008),
(4, 'Anurag Thakur', 'Shimla', 2016),
(5, 'N. Srinivasan', 'Chennai', 2011),
(6, 'Jagmohan Dalmiya', 'Kolkata', 2001),
(7, 'Sourav Ganguly', 'Kolkata', 2019),
(8, 'Rajeev Shukla', 'Lucknow', 2020),
(9, 'Amit Shah', 'Ahmedabad', 2021),
(10, 'Jay Shah', 'Ahmedabad', 2022);


INSERT INTO ipl (ipl_id, season_year, sponsor, bcci_id) VALUES
(1, 2015, 'Pepsi', 1),
(2, 2016, 'Vivo', 2),
(3, 2017, 'Vivo', 3),
(4, 2018, 'Vivo', 4),
(5, 2019, 'Vivo', 5),
(6, 2020, 'Dream11', 6),
(7, 2021, 'Vivo', 7),
(8, 2022, 'Tata', 8),
(9, 2023, 'Tata', 9),
(10, 2024, 'Tata', 10);


INSERT INTO team (team_id, team_name, home_ground, ipl_id) VALUES
(101, 'Mumbai Indians', 'Wankhede Stadium', 10),
(102, 'Chennai Super Kings', 'M. A. Chidambaram Stadium', 10),
(103, 'Royal Challengers Bangalore', 'M. Chinnaswamy Stadium', 10),
(104, 'Kolkata Knight Riders', 'Eden Gardens', 10),
(105, 'Rajasthan Royals', 'Sawai Mansingh Stadium', 10),
(106, 'Sunrisers Hyderabad', 'Rajiv Gandhi Stadium', 10),
(107, 'Delhi Capitals', 'Arun Jaitley Stadium', 10),
(108, 'Punjab Kings', 'PCA Stadium Mohali', 10),
(109, 'Gujarat Titans', 'Narendra Modi Stadium', 10),
(110, 'Lucknow Super Giants', 'Ekana Stadium', 10);
 select * from team ;
 select * from ipl;
 select * from bcci;