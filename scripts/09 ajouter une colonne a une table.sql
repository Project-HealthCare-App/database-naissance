USE `db-naissance`;

alter table profiles
add creation datetime not null default current_timestamp;

select * from profiles;