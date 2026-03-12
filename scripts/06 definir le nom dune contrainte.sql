-- utiliser la base de donnée créer
USE `db-naissance`;

/* créer la table roles
 */
CREATE TABLE role (
	id int auto_increment,
	label varchar (100),
    descriptions text,
    primary key (id),
    constraint role_is_unique unique(label)
);

insert into role (label, descriptions)
values
('ADMINISTRATOR', 'Gestionnaire de lapplication'),
('AGENT', 'employer de mairie'),
('PUBLIC', 'civil');

select * from role;