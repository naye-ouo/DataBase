create database db_ourmember;
use db_ourmember;

create table tbl_member(
	memNo			int				auto_increment, -- 유니크한 회원 번호를 자동으로 부여
    memId			varchar(20)		unique			not null,
    memPw			varchar(20)		not null,
    memMail			varchar(50)		not null,
    memRegDate		timestamp		default current_timestamp,
    primary key(memNo)
);

desc tbl_member;

-- Create
insert into tbl_member(memId, memPw, memMail)
values('gildong','1234','gildong@gmail.com');

-- Read
select * from tbl_member;

-- Delete
delete from tbl_member where memNo > 0;

