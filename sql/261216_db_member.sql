-- 데이터 베이스 생성
create database db_member; -- db_member 라는 데이터베이스를 schemas 에 생성하겠다
                           -- ctrl + enter 스크립트 실행
-- 데이터 베이스 활성화
use db_member; -- 앞으로 데이터베이스 명령어를 어디다가 쓸지 설정

-- 테이블 생성
-- varchar == String / unique == 데이터 무결성(제약조건)
-- not null 필수 입력 사항
create table tbl_member(
	memId		varchar(20)		unique		not null,
    memPw		varchar(50)		not null,
    memName		varchar(50)		not null,
    memAge		int,
    memAddr		varchar(50)
);

-- 테이블 명세서 보기
desc tbl_member; -- desc == 설명하다

-- 현재 데이터베이스에 있는 모든 테이블 목록 보기
show tables;

-- 현재 서버에 있는 모든 데이터베이스 목록 보기
show databases;

-- Create Read Update Delete : CRUD
-- Create(생성)
insert into tbl_member(memId, memPw, memName) value("gildong","1234","Hong Gildong");
insert into tbl_member(memId, memPw, memName) value("chanho","5678","Park Chanho");
insert into tbl_member(memId, memPw, memName) value("saeri","9012","Park Saeri");

-- Read(조회)
select * from tbl_member;
-- 로그인할 때 사용하는 구문
select * from tbl_member where memId = 'saeri' AND memPw = '9012';

-- Update(수정)
-- where == if
update tbl_member set memPw = '0000' where memId = 'gildong';

-- Delete(삭제)
delete from tbl_member where memId = 'gildong';

-- Alter(컬럼 추가) 기존 테이블 수정
alter table tbl_member add column memRegDate  dateTime;
alter table tbl_member add column memModeDate  dateTime;

-- Alter(컬럼 삭제) 기존 테이블 삭제
alter table tbl_member drop column memModeDate;

-- Alter(컬럼 이름, 데이터타입 변경) -> memAddr varchar(50) => memAdd varchar(100) 변경 하고 싶음
alter table tbl_member change column memAddr memAdd varchar(100);

-- table 삭제
drop table tbl_member;


