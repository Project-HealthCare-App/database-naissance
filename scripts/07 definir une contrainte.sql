USE `db-naissance`;

alter table profiles
add constraint email_is_unique
UNIQUE (email);


alter table profiles
add constraint phone_is_unique
UNIQUE (phone);
