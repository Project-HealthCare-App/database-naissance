-- Supprimer une base de donnée si elle existe
DROP DATABASE IF EXISTS `db-naissance`;

-- Créer une base de donnée 
CREATE DATABASE `db-naissance`;

-- utiliser la base de donnée créer
USE `db-naissance`;

-- créer la table ADRESS
create table address (
	id int auto_increment primary key,
	street varchar (255),
    zip int (50),
    city varchar (200),
    country varchar (100)
);

INSERT INTO address (zip, city, street, country) 
VALUES 
('883', 'Macdona', 'Monitor Street', 'Cameroun'),
('571', 'Datil', 'Matthews Place', 'Ghana'),
('897', 'Suitland', 'Celeste Court', 'Ghana'),
('765', 'Grayhawk', 'Wolf Place', 'Ghana'),
('792', 'Tedrow', 'Nova Court', 'Benin'),
('213', 'Swartzville', 'Jerome Avenue', 'France'),
('947', 'Salvo', 'Denton Place', 'Cote d\'ivoire'),
('409', 'Gratton', 'Schweikerts Walk', 'Benin'),
('494', 'Baden', 'Orient Avenue', 'Ghana'),
('448', 'Indio', 'Jodie Court', 'Cameroun');

select *
from address;