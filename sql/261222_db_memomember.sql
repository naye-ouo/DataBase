create database db_memomember;

use db_memomember;

create table tbl_member(
	memId		varchar(12)		unique		not null,
    memPw		varchar(12)		not null,
    memName		varchar(8)		not null,
    memMail		varchar(30)		not null
);

desc tbl_member;

select * from tbl_member;