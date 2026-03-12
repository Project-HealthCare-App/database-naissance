
-- utiliser la base de donnée créer
USE `db-naissance`;

insert into roles (label, descriptions)
values
('ADMINISTRATOR', 'Gestionnaire de lapplication'),
('AGENT', 'employer de mairie'),
('PUBLIC', 'civil');

-- select * from roles;

insert into address (street, zip, city, country)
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

-- select * from address;

insert into profiles (first_name, last_name, gender, email, phone, roles_id) 
VALUES ('Fanny', 'Dale', 'female', 'fannydale@exoswitch.com', '+1 (866) 562-3793', 1),
('Vasquez', 'Weiss', 'male', 'vasquezweiss@exoswitch.com', '+1 (968) 431-2373', 2),
('Shannon', 'Noel', 'male', 'shannonnoel@exoswitch.com', '+1 (809) 414-2531', 3),
('Price', 'Donovan', 'male', 'pricedonovan@exoswitch.com', '+1 (907) 581-3762', 2),
('Woodard', 'Sutton', 'male', 'woodardsutton@exoswitch.com', '+1 (861) 497-3663', 1),
('Golden', 'Sweet', 'male', 'goldensweet@exoswitch.com', '+1 (867) 527-3172', 3),
('Kelly', 'Monroe', 'female', 'kellymonroe@exoswitch.com', '+1 (824) 518-2986', 2),
('Lourdes', 'Phillips', 'female', 'lourdesphillips@exoswitch.com', '+1 (947) 568-3462', 1),
('Todd', 'Roy', 'male', 'toddroy@exoswitch.com', '+1 (824) 532-3233', 2),
('Vang', 'Beasley', 'male', 'vangbeasley@exoswitch.com', '+1 (987) 462-2120', 1),
('Deann', 'Mcdowell', 'female', 'deannmcdowell@exoswitch.com', '+1 (917) 515-3014', 2),
('Sloan', 'Bailey', 'male', 'sloanbailey@exoswitch.com', '+1 (981) 497-3070', 3);

-- select * from profiles;
