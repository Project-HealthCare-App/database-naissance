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

-- Créer la table permissions
CREATE TABLE permissions (
	id int auto_increment primary key,
	label varchar (100) unique,
    descriptions text,
    creation datetime not null default current_timestamp
);

-- Créer la table role_permission
CREATE TABLE role_permission (
	id int auto_increment primary key,
    roles_id int,
    permissions_id int,
    creation datetime not null default current_timestamp,
    constraint role_permission_roles_fk foreign key (roles_id) references roles (id),
    constraint role_permission_permissions_fk foreign key (permissions_id) references permissions (id)
);


-- Créer la table address
create table address (
	id int auto_increment primary key ,
	street varchar (255),
    zip varchar(10),
    city varchar (200),
    country varchar (100),
    creation datetime not null default current_timestamp
);

-- Créer la table status
CREATE TABLE status (
	id int auto_increment primary key,
	label varchar (100) ,
    creation datetime not null default current_timestamp
);

-- Créer la table company
CREATE TABLE company (
	id int auto_increment primary key,
	name varchar (100) ,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint company_address_fk foreign key (address_id) references address (id)
);

-- Créer la table city_Hall
CREATE TABLE city_Hall (
	id int auto_increment primary key,
	name varchar (100) ,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint city_Hall_address_fk foreign key (address_id) references address (id)
);

-- Créer la table births
CREATE TABLE births (
	id int auto_increment primary key,
	name varchar (100) ,
    company_id int ,
    creation datetime not null default current_timestamp,
    constraint births_company_fk foreign key (company_id) references company (id)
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
    constraint profiles_address_fk foreign key (address_id) references address (id),

    city_Hall_id int ,
    constraint profiles_city_Hall_fk foreign key (city_Hall_id) references city_Hall (id)
);

-- Créer contrainte
alter table profiles
add constraint profile_email_is_unique
UNIQUE (email);

-- Créer la table declarations
CREATE TABLE declarations (
	id int auto_increment primary key,
	status_id int ,
    company_id int ,
    profiles_id int ,
    creation datetime not null default current_timestamp,

    constraint declarations_status_fk foreign key (status_id) references status (id),
    constraint declarations_company_fk foreign key (company_id) references company (id),
    constraint declarations_profiles_fk foreign key (profiles_id) references profiles (id)
);

-- Créer la table requests
CREATE TABLE requests (
	id int auto_increment primary key,
	status_id int ,
    company_id int ,
    profiles_id int ,
    creation datetime not null default current_timestamp,

    constraint requests_status_fk foreign key (status_id) references status (id),
    constraint requests_company_fk foreign key (company_id) references company (id),
    constraint requests_profiles_fk foreign key (profiles_id) references profiles (id)
);