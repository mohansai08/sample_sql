create database nnn;
use nnn;
create table sailor(sid int(20)primary key,sname char(20),rating int(10),sage varchar(70));
create table boat(bid int(10)primary key,bname char(20),color char(20));
create table reservation(rid int(10)primary key, sid int,foreign key(sid)references sailor(sid),bid int,foreign key(bid)references boat(bid),date date,duration int(10));
insert into sailor values(1,'Dustin',7,45),(2,'Brutus',1,33),(3,'laura',8,55),(4,'andy',8,25),(5,'rusty',10,35),(6,'horatio',7,35),(7,'Zelda',10,16),(8,'horatio',9,35),(9,'amy',3,25),(10,'Bob',3,63);
insert into boat values(1,'interlake','blue'),(2,'Interlake','red'),(3,'Clipper','green'),(4,'Marine','red');
insert into reservation values(1,1,1,'2007-10-10',60),(2,1,2,'2007-10-10',60),(3,1,3,'2007-08-07',60),(4,1,4,'2007-07-07',90),(5,3,2,'2007-10-11',90),(6,3,3,'2007-06-11',60),(7,3,4,'2007-12-11',90),(8,6,1,'2007-05-09',60),(9,6,2,'2007-08-09',60),(10,7,3,'2007-08-09',60);
show tables;
select sname from saf where rating = 8;

select rating from saf where sname="Dustin";
select sname from saf where rating  between 1 and 8 ;
select sname from saf where rating  in (1,8) ;
select sname from saf where rating  not in (1,8);
select sname from saf where sname  LIKE "_n%";
select * from saf;
select distinct rating from saf;
select count(sname)from saf where sname like'd%';
select sname from saf  Where sid in (select sid from Reservations where bid= 1);
show databases;
select *from saf;
select *from boats;
select sname from saf  where sid in(select sid from Reservations where bid in(select bid from boats where color='red' ));
select color from boats where bid in (select bid from Reservations where bid in (select sid from saf  where sname = 'Dustin'));
select sname from saf where sid in (select sid from Reservations where date = '2007-10-11');
select count(bid) from Reservations where sid in (select sid from saf where sname='Dustin');
select sname from saf where sid in (select sid from Reservations where bid in( select bid from Reservations where bid>=1));
select sname from saf where sid in (select sid from Reservations where bid in( select bid from boats where color='green' or color='red'));
select sid from saf where rating=10 or sid in ( select sid from Reservations where bid=1);

select sname from saf where sid in (select sid from Reservations where bid in( select bid from boats where color='red' and  color ='green'));
 select sid from saf where sid in (select sid from Reservations where bid in (select bid from boats where color ='red' ))and sid not in (select sid from Reservations where bid in (select bid from boats where color ='green'));
select sage from saf where sname like 'b%';
select sage from saf where sname like '%y';
select sage from saf where sname like 'b%' and sname like'%b';
select sage from saf where sname like length(sname)=3;
select sid, upper(sname) as sname,sage from saf;
select sid,replace(sname,'A','I') as sname,sid from saf;
select COUNT(*) from Reservations;
select COUNT(*) from Saf where sname = 'horatio';
select avg(sage) from saf;
select * from Reservations ORDER BY duration;
select COUNT(*) from Saf where sage between 25 and 35 and rating >= 3;
select COUNT(*) from Reservations where bid in (SELECT bid FROM Boat WHERE name = 'Clipper');
select sid,sname from saf where sid in (select sid from Reservations where date ='2007-10-10');
select concat(bid,'_',bname)as boat,color from boats;
select sname from saf where sid in 
(select sid from Reservations where bid in 
(select bid from boats where bname not like ('i%')));
select * from boats where color not like ('%d');
SELECT UPPER(sname) AS MOHAN, Sage,sid,rating FROM saF;
SELECT CONCAT(UPPER(SUBSTR(bname, 1, 1)), LOWER(SUBSTR(bname, 2))) AS bname, bid, color FROM Boats;
SELECT rating, AVG(sage) from Saf group by rating;
SELECT sname FROM Saf WHERE sage > (select MAX(sage) from Saf where rating = 10);
select SUM(rating) FROM Saf;
SELECT COUNT(*) FROM Reservation WHERE bid IN (SELECT bid FROM boat WHERE bname = 'Clipper');
select * from Saf ORDER BY sage;
select * from Saf ORDER BY rating DESC;
SELECT * FROM Saf ORDER BY rating DESC, sage;
SELECT sname FROM Saf ORDER BY sname;
SELECT COUNT(rid) FROM Reservation;
SELECT COUNT(*) FROM Sailor WHERE sname = 'Horatio';
SELECT AVG(sage) FROM Sailor;
SELECT * FROM Reservation ORDER BY duration DESC;
SELECT COUNT(*) FROM Sailor WHERE sage BETWEEN 25 AND 35 AND rating >= 3;
select count(bid) from reservation where bid in (select bid from boat where color ='red' and sid in (select sid from sailor where sage >= 30));
select avg(sage)from sailor order by rating asc;
SELECT sname FROM Sailor WHERE sage > (SELECT MAX(sage) FROM Sailor WHERE rating = 10);
SELECT SUM(rating) FROM Sailor;
SELECT * FROM Sailor ORDER BY sage asc;
SELECT * FROM Sailor ORDER BY rating DESC;
SELECT * FROM Sailor ORDER BY rating DESC, sage;
SELECT sname FROM Sailor ORDER BY sname asc;
SELECT * FROM Sailor ORDER BY rating , sage desc;
select sage from sailor ORDER BY rating asc;
select min(sage),rating from sailor where sage>=18 group by rating having count(rating)>=2;
select count(rid) from reservation where bid in (select bid from boat where color ='red');
select avg(sage) from sailor group by rating having count(rating)>= 2;
SELECT rating FROM Sailor GROUP BY rating HAVING AVG(sage) = (SELECT MIN(AVG(sage)) FROM Sailor GROUP BY rating);
SELECT rating
FROM Sailor
GROUP BY rating
HAVING AVG(sage) = (
    SELECT MIN(avg_age)
    FROM (
        SELECT AVG(sage) AS avg_age
        FROM Sailor
        GROUP BY rating
    ) AS AvgAges
);
CREATE VIEW ExpertSailors AS
SELECT *
FROM Sailor
WHERE rating > 8;