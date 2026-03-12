-- Supprimer une base de donnée si elle existe
DROP DATABASE IF EXISTS `db-naissance`;

-- Créer une base de donnée 
CREATE DATABASE `db-naissance`;

-- utiliser la base de donnée créer
USE `db-naissance`;


-- Créer la table roles
CREATE TABLE roles (
	id int auto_increment primary key,
	label varchar (100) unique,
    descriptions text,
    creation datetime not null default current_timestamp
);


-- Créer la table address
create table address (
	id int auto_increment primary key ,
	street varchar (255),
    zip int (10),
    city varchar (200),
    country varchar (100),
    creation datetime not null default current_timestamp
);

-- Créer la table profiles
create table profiles (
	id int auto_increment primary key,
    gender varchar (100),
    first_name varchar (255),
    last_name varchar (255),
    email varchar (200),
    phone varchar (35) unique,
    creation datetime not null default current_timestamp,
    roles_id int ,
    constraint profiles_role_fk foreign key (roles_id) references roles (id),
    
    address_id int ,
    constraint profiles_address_fk foreign key (address_id) references address (id)
);

-- Créer contrainte
alter table profiles
add constraint profile_email_is_unique
UNIQUE (email);

