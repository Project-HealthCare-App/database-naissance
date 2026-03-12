-- utiliser la base de donnée créer
USE `db-naissance`;

/* créer la table roles
 */
CREATE TABLE ROLES (
	label varchar (100),
    descriptions varchar (200)
);

-- Insérer les données dans la table
insert into ROLES (label, descriptions)
values
('ADMINITRATEUR', 'Gestionnaire de lapplication'),
('CONSEILLER MUNICIPAL', 'employer de mairie'),
('USAGER', 'civil');

-- afficher les roles
select *
from ROLES