-- Supprimer une base de donnée si elle existe
DROP DATABASE IF EXISTS `db-naissance`;

-- Créer une base de donnée 
CREATE DATABASE `db-naissance`;

-- utiliser la base de donnée créer
USE `db-naissance`;

/* créer la table ADRESS et créer les colonnes à utiliser
	Dans cette table on stocke toutes les adresses
 */
CREATE TABLE ADRESS (
	street varchar (200),
    zip int (5),
    city varchar (200),
    country varchar (100)
);

-- Insérer les données dans la table  une ligne
insert into ADRESS (street, zip, city, country)
values
('6 RUE MARECHAL LECLERC', '21000', 'DIJON', 'FRANCE');

-- Insérer les données dans la table plusieurs lignes
insert into ADRESS (street, zip, city, country)
values
('45 AVENUE JEAN JAURES', '69007', 'LYON', 'FRANCE'),
('8 RUE DU GENERAL DE GAULLE', '67000', 'STRASBOURG', 'FRANCE'),
('23 BOULEVARD VICTOR HUGO', '06000', 'NICE', 'FRANCE'),
('17 RUE SAINT FERREOL', '13001', 'MARSEILLE', 'FRANCE'),
('5 RUE NATIONALE', '59800', 'LILLE', 'FRANCE'),
('29 AVENUE DE LA REPUBLIQUE', '31000', 'TOULOUSE', 'FRANCE'),
('14 RUE DES ECOLES', '44000', 'NANTES', 'FRANCE'),
('9 RUE DE LA POSTE', '2000', 'YAOUNDE', 'CAMEROUN'),
('31 AVENUE BONANDJO', '1400', 'DOUALA', 'CAMEROUN');

-- Lire les données de la table
select *
from ADRESS;

