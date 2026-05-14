create database KhaoSat02;
use KhaoSat02;

create table Teams(
	team_id VARCHAR(5) primary key,
    team_name VARCHAR(100) not null unique,
	stadium VARCHAR(100) not null,
	coach VARCHAR(100) not null,
	market_value DECIMAL(15,2) not null,
	status VARCHAR(20) not null
);

create table Players (
	player_id VARCHAR(5) primary key,
    full_name VARCHAR(100) not null,
    position VARCHAR(50) not null,
	nationality VARCHAR(50) not null,
	team_id VARCHAR(5) not null,
	salary DECIMAL(15,2) not null,
    foreign key(team_id) references Teams(team_id)
);

create table Matches (
	match_id INT primary key auto_increment,
	team_id VARCHAR(5) not null,
	opponent_name VARCHAR(100) not null,
	match_date DATETIME not null,
	ticket_sold INT,
    foreign key (team_id) references Teams(team_id)
);

create table Statistics (
	stat_id INT primary key not null auto_increment,
	match_id INT not null,
	player_id VARCHAR(5) not null,
	goals INT not null,
	assists INT not null,
    foreign key(match_id) references Matches(match_id),
    foreign key(player_id) references Players(player_id)
);

-- Yêu cầu bổ sung
-- 1
alter table Teams
add constraint ck_market_value check(market_value > 0);

show create table Teams;

-- 2
alter table Teams
alter column status set default 'Active';

-- 3
alter table Players
add column birth_year INT;

select * from Players;

-- Phần 2

insert into Teams(team_id, team_name, stadium, coach, market_value, status)
values('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');


insert into Players (player_id, full_name, position, nationality, team_id, salary, birth_year)
values ('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);   

insert into Matches (match_id, team_id, opponent_name, match_date, ticket_sold)
values(1, 'T01', 'Arsenal', '2025-11-10 20:00:00', 55000), 
(2, 'T03', 'Manchester United', '2025-11-12 18:30:00', 60000), 
(3, 'T05', 'Manchester City', '2025-11-15 22:00:00', 40000), 
(4, 'T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

insert into Statistics (stat_id, match_id, player_id, goals, assists)
values(1, 1, 'P01', 2, 0),
(2, 1, 'P02', 1, 1), 
(3, 2, 'P03', 1, 0), 
(4, 3, 'P01', 1, 0),
(5, 3, 'P05', 0, 1);

insert into Statistics (stat_id, match_id, player_id, goals, assists)
values(6, 1, 'P02', 2, 2);

-- cập nhật Coach T04
update Teams
set coach = 'Ruud van Nistelrooy'
where team_id = 'T04';

select * from Teams;

-- Tăng lương tuần
update Players
set salary = salary + salary * 0.1
where nationality = 'Anh';

select * from Players;

-- Xóa Thống kê
delete from Statistics
where goals = 0 and assists = 0;
select * from Statistics;

-- cập nhật status
update Teams
set status = 'Relegated'
where market_value < 900000000;
select * from Teams;

-- cập nhật tickt_sold
update Matches
set ticket_sold = 0
where match_date between '2025-11-1' and  '2025-11-30';
select * from Matches;


-- Phần 3
-- 1
select * from Players
where salary between 200000 and 400000;

-- 2--
select  full_name, position 
from Players 
where full_name like '%b%' and full_name like '% %'; 


-- 3
select team_name, stadium, market_value
from Teams
order by market_value desc;

-- 4
select * from Players
order by birth_year desc
limit 3;

-- 5
select * from Matches
where match_date between '2025-11-1' and  '2025-11-30';

-- 6
select * from Teams
where team_name like 'Man%' and team_name like '%City';

-- 7 
select * from Players
join Statistics on Players.player_id = Statistics.player_id
where goals >= 1 and goals <=3;

-- 8
select * from Teams
order by stadium asc;

-- phần nâng cao
-- 1
select m.match_id, p.full_name, s.goals, m.match_date
from Statistics s
join Matches m on s.match_id = m.match_id
join Players p on s.player_id = p.player_id
where nationality = 'Na Uy';

-- 2
select nationality as Quoc_Tich, count(player_id) as So_Cau_Thu from Players
group by nationality;

-- 3--
select team_name, count(match_id)
from Teams t
left join Matches m on t.team_id = m.team_id 
group by team_name;

-- 4
select p.player_id, p.full_name, p.position, p.nationality, p.team_id, p.salary, p.birth_year,s.goals, s.assists  from Players p
join Statistics s on p.player_id = s.player_id
where goals < 1 or assists < 1;

-- 5
select team_name, sum(salary)
from Teams t
join Players p on t.team_id = p.team_id 
group by team_name;

-- 6 
select full_name, count( distinct m.match_id) as Ma_Tran_Dau, sum(goals) as So_Ban_Thang
from Statistics s
join Matches m on s.match_id = m.match_id
join Players p on s.player_id = p.player_id
group by full_name
having So_Ban_Thang >=2;

-- 7
select full_name, position, nationality, team_id, salary
from Players
where salary = (select max(salary) from Players);

-- 8
select * from Matches 
where 





