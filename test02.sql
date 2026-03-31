CREATE TABLE usertbl -- 회원 테이블
( userID CHAR(8) primary key, -- 사용자 아이디
name VARCHAR(10), -- 이름
birthYear INT, -- 출생년도
addr CHAR(2), -- 지역(경기, 서울, 경남 등으로 글자만 입력)
mobile1 CHAR(3), -- 휴대폰의국번(011,016,017,018,019,010 등)
mobile2 CHAR(8), -- 휴대폰의 나머지 전화번호(하이픈 제외)
height SMALLINT, -- 키
mDate DATE -- 회원 가입일
);

INSERT INTO usertbl VALUES('LSG', '이승기', 1987, '서울', '011', '1111111', 182, '2008-8-8');
INSERT INTO usertbl VALUES('KBS', '김범수', 1979, '경남', '011', '2222222', 173, '2012-4-4');
INSERT INTO usertbl VALUES('KKH', '김경호', 1971, '전남', '019', '3333333', 177, '2007-7-7');
INSERT INTO usertbl VALUES('JYP', '조용필', 1950, '경기', '011', '4444444', 166, '2009-4-4');
INSERT INTO usertbl VALUES('SSK', '성시경', 1979, '서울', NULL  , NULL      , 186, '2013-12-12');
INSERT INTO usertbl VALUES('LJB', '임재범', 1963, '서울', '016', '6666666', 182, '2009-9-9');
INSERT INTO usertbl VALUES('YJS', '윤종신', 1969, '경남', NULL  , NULL      , 170, '2005-5-5');
INSERT INTO usertbl VALUES('EJW', '은지원', 1972, '경북', '011', '8888888', 174, '2014-3-3');
INSERT INTO usertbl VALUES('JKW', '조관우', 1965, '경기', '018', '9999999', 172, '2010-10-10');
INSERT INTO usertbl VALUES('BBK', '바비킴', 1973, '서울', '010', '0000000', 176, '2013-5-5');

SELECT * FROM USERTBL;

CREATE TABLE buytbl
( num INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
userid CHAR(8) NOT NULL,
prodName CHAR(6) NOT NULL,
groupName CHAR(4),
price INT NOT NULL,
amount SMALLINT NOT NULL,
FOREIGN KEY(userid) REFERENCES usertbl(userID)
);

INSERT INTO buytbl VALUES(NULL, 'KBS', '운동화', NULL, 30, 2);
INSERT INTO buytbl VALUES(NULL, 'KBS', '노트북', '전자', 1000, 1);
INSERT INTO buytbl VALUES(NULL, 'JYP', '모니터', '전자', 200, 1);
INSERT INTO buytbl VALUES(NULL, 'BBK', '모니터', '전자', 200,  5);
INSERT INTO buytbl VALUES(NULL, 'KBS', '청바지', '의류', 50,   3);
INSERT INTO buytbl VALUES(NULL, 'BBK', '메모리', '전자', 80,  10);
INSERT INTO buytbl VALUES(NULL, 'SSK', '책'    , '서적', 15,   5);
INSERT INTO buytbl VALUES(NULL, 'EJW', '책'    , '서적', 15,   2);
INSERT INTO buytbl VALUES(NULL, 'EJW', '청바지', '의류', 50,   1);
INSERT INTO buytbl VALUES(NULL, 'BBK', '운동화', NULL   , 30,   2);
INSERT INTO buytbl VALUES(NULL, 'EJW', '책'    , '서적', 15,   1);
INSERT INTO buytbl VALUES(NULL, 'BBK', '운동화', NULL   , 30,   2);

SELECT * FROM buytbl;


CREATE TABLE prodTbl
( proCode CHAR(3) NOT NULL,
prodID CHAR(4) NOT NULL,
prodDate DATETIME NOT NULL,
prodCur CHAR(10) NULL);

desc prodTbl;
ALTER TABLE prodTbl
ADD CONSTRAINT PK_prodTbl_proCode_prodID PRIMARY KEY (proCode, prodID);
show index from prodtbl;

ALTER TABLE usetbl
DROP primary key;

SHOW INDEX FROM prodtbl;

SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.tABLE_CONSTRAINTS
WHERE TABLE_SCHEMA='tabledb' AND TABLE_NAME = 'usetbl';

DROP TABLE IF EXISTS prodtbl;
CREATE TABLE usertbl
(userID CHAR(3) PRIMARY KEY,
name VARCHAR(10),
birthYear INT CHECK (birthYear >= 1900 AND birthYear <= 2023),
mobile1 CHAR(3) NULL,
CONSTRAINT CK_name CHECK (name IS NOT NULL)
);

ALTER TABLE usetbl drop CONSTRAINT CK_name;

DROP TABLE IF EXISTS usertbl;
CREATE TABLE usertbl
(userID CHAR(3) NOT NULL PRIMARY KEY,
name VARCHAR(10) NOT NULL,
birthYear INT NOT NULL DEFAULT -1,
addr CHAR(2) NOT NULL DEFAULT '서울',
mobile1 CHAR(3) NULL,
mobile2 CHAR(8) NULL,
height SMALLINT NULL DEFAULT 170,
mDate DATE NULL
);
desc usertbl;

alter table usertbl
alter column mobile1 set default '010';

ALTER TABLE usertbl change height he int;

ALTER TABLE usertbl modify he SMALLINT;

ALTER TABLE usertbl
ADD homepage VARCHAR(30) -- 열추가
DEFAULT 'http://www.hanbit.co.kr' -- 디폴트값
NULL; -- NULL 허용함

ALTER TABLE usertbl
ADD homepage2 VARCHAR(30) DEFAULT 'http://www.hanbit.co.kr' AFTER he;

ALTER TABLE usertbl
CHANGE COLUMN name uName VARCHAR(20) NULL;

ALTER TABLE usertbl
DROP COLUMN homepage;

DROP TABLE IF EXISTS usertbl;
CREATE TABLE usertbl
( userID  CHAR(8),
 name    VARCHAR(10),
 birthYear   INT,  
 addr     CHAR(2),
 mobile1   CHAR(3),
 mobile2   CHAR(8),
 height    SMALLINT,
 mDate    DATE
);

INSERT INTO usertbl VALUES('LSG', '이승기', 1987, '서울', '011', '1111111', 182, '2008-8-8');
INSERT INTO usertbl VALUES('KBS', '김범수', NULL, '경남', '011', '2222222', 173, '2012-4-4');
INSERT INTO usertbl VALUES('KKH', '김경호', 1871, '전남', '019', '3333333', 177, '2007-7-7');
INSERT INTO usertbl VALUES('JYP', '조용필', 1950, '경기', '011', '4444444', 166, '2009-4-4');

delete from buytbl where userid='BBK';

DROP TABLE IF EXISTS buytbl;
CREATE TABLE buytbl
(  num int AUTO_INCREMENT PRIMARY KEY,
  userid  CHAR(8),
  prodName CHAR(6),
  groupName CHAR(4),
  price     INT ,
  amount   SMALLINT
);

INSERT INTO buytbl VALUES(NULL, 'KBS', '운동화', NULL   , 30,   2);
INSERT INTO buytbl VALUES(NULL,'KBS', '노트북', '전자', 1000, 1);
INSERT INTO buytbl VALUES(NULL,'JYP', '모니터', '전자', 200,  1);
INSERT INTO buytbl VALUES(NULL,'BBK', '모니터', '전자', 200,  5);

SELECT * FROM buytbl;

ALTER TABLE usertbl
ADD CONSTRAINT PK_usertbl_userID PRIMARY KEY (userID);

ALTER TABLE buytbl
ADD CONSTRAINT FK_usertbl_userID FOREIGN KEY(userid) REFERENCES usertbl (userID);

SELECT constraint_name, constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'tabledb'   AND table_name = 'buytbl';

DROP TABLE IF EXISTS v_usertbl;
CREATE VIEW v_usertbl
as
select userid, name, addr from usertbl;

select table_schema, table_name, table_type
from information_schema.TABLES
WHERE table_type LIKE 'VIEW' and table_schema='tabledb';

SELECT * from v_usertbl;
select userid, name from v_usertbl;


DROP TABLE IF EXISTS v_userbuytbl;
CREATE VIEW v_userbuytbl
AS
SELECT U.userid, U.name, B.prodName, U.addr, CONCAT(U.mobile1, U.mobile2) AS '연락처'
FROM usertbl U
INNER JOIN buytbl B
ON U.userid = B.userid;

show full tables in tabledb where table_type like 'VIEW';

select * from v_userbuytbl;
select userid, name, prodName from v_userbuytbl;

show full tables in tabledb where table_type like 'VIEW';

show create view v_userbuytbl;
