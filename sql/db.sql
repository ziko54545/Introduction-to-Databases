--affichier hello world /**/
select 'hello world';
------------------- type of data ---------
int =>-25556/12514;
unsigned int >0;
decimal(5,3) =>555.555;
float =decimal
double
-- varchar---
varchar=>"hello";no espace
char =>+esapace
-- text---
text 
tinytext
longtext
---date---
date =>aa/mm/jj ou aajjmm
datetime =>'aaaa-mm-jj hh:mm:ss'ou nombre
---- time *--
hh:mm:ss
-- year ---
2020 2023
--- timestamp *----
1970 a 2025 on seconde
------------------- base de donnes ----------
create database riko ;
---- delete----
drop database if exists  riko ;
----- use ------
use riko ;
------------------- table--------------- ------------
-- show all tabels
show tables;
create table table_name (
  cloumn1 datatype ,
  cloumn2 datatype 
);
----- delete ----
drop table table_name;
--- modifie ----
alter table emp
------- add-------
alter table emp
add cloumn prenom varchar(50) after nom ;
------- drop ------
alter table emp
drop cloumn prenom
----------------------  NOT NULL AND UNIQUE  ----------
select * from emp
------  nulll ----
insert into emp values (nulll)
----- unique ------ 
cni varchar(50) not nulll unique
------------------------------ CHECK AND DEFAULT -----------
ville varchar(50) DEFAULT 'casa',
date_em date DEFAULT current_date(),
age int CHECK (age>=18)
poste varchar(50) CHECK (poste in('em','ro','ol'))
------------------- PRYMARY KEY(ne pas null obli) ---------------------
--- m1
cni varchar(50) PRYMARY key ,
--- m2 fin
PRYMARY KEY(cni)
--- m3 
costraint Pk_nomtable PRYMARY key (cne)

--- bara table ---
--- m4 ---
alter etd
add PRYMARY key (cne);
---- m5 
alter etd
costraint Pk_nomtable PRYMARY key (cne);
----- drop primary -----
alter etd
drop PRYMARY key ;
--------------------- forgein key () etd group ------------
--- group first 
primary key (group_id)
---- etd 
--- m1
cne varchar(50) primary key
group_id int (50)
forgein key (fK_group_id) REFERENCES group(group_id)
--- m2
costraint FK_groupid forgein KEY (group_id) REFERENCES group(group_id)

--- BARA
alter table etd
add forgein key (fK_group_id) REFERENCES group(group_id);
--- drop
alter table etd
drop forgein key fK_group_id
--------------------------- INSERT INTO  -------------------
insert into etd values('riko',.1997);
insert into etd set nom='riko',prenom='hannane';
--- specifique
insert into (nom,age)
values ('riko',20)
-- becopu des utilisateur

insert into (nom,age)
values ('riko',20),
('riko',20),
('riko',20),
('riko',20),
------------------------udapte----------------------
udapte etd
set nom='riko'WHERE id=3;
------------------------delete ----------------------
DELETE from  etd
WHERE id=3;
------------------- select ---------------
select * from etd;
select prenom ,nom from etd;
select prenom ,nom from etd WHERE id='3';
select prenom ,nom from etd WHERE date_em<'1997-01-01';
--------------------- operteur ------------------
= ,>= ,!=,<=>,||,&&,not,AND,or,XOR

select prenom ,nom from etd WHERE (date_em<'1997-01-01' )AND (nom="hqli");
select prenom ,nom from etd WHERE (date_em<'1997-01-01' )or (nom="hqli");
// Xor un seul
select prenom ,nom from etd WHERE (date_em<'1997-01-01' )XOR (nom="hqli");
--- ---------------------like *************
-- % => START WHITE
select prenom ,nom from etd WHERE  (nom like "%hqli");
-- wast
select prenom ,nom from etd WHERE  (nom like "%hqli%");
-- _ =/ one caractere seconde positon
select prenom ,nom from etd WHERE  (nom like "_hqli%");
-- E__%
START WHITE E and having 3 chars
-- start b and end e
B % I
-------------------------------- betwenn
select 
* from etd WHERE date_em
betweEn '2000-01-10'AND '2006-01-10'
select 
* from etd WHERE note
betweEn 15 AND 14
-------------------------- in ---------------
select 
* from etd WHERE nom
in ('mohamed','said','radi')
select 
* from etd WHERE note
in (10,11,12)
--------------------- order by -------------------
--ASC=>b-o
select 
* from etd 
order by nom ASC
-- DESC o-p
select 
* from etd 
order by nom DESC 



























