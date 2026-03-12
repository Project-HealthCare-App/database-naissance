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

insert into profiles (first_name, last_name, gender, email, phone, roles_id, address_id) 
VALUES 
('Fanny', 'Dale', 'female', 'fannydale@exoswitch.com', '+1 (866) 562-3793', (select id from roles where label = 'PUBLIC'), (select id from address where city = 'DOUALA' limit 1)),
('Vasquez', 'Weiss', 'male', 'vasquezweiss@exoswitch.com', '+1 (968) 431-2373', (select id from roles where label = 'AGENT'), null),
('Shannon', 'Noel', 'male', 'shannonnoel@exoswitch.com', '+1 (809) 414-2531', (select id from roles where label = 'ADMINISTRATOR'), (select id from address where country = 'FRANCE' and street = '8 RUE DU GENERAL DE GAULLE' limit 1)),
('Price', 'Donovan', 'male', 'pricedonovan@exoswitch.com', '+1 (907) 581-3762', (select id from roles where label = 'PUBLIC'), (select id from address where city = 'NICE' limit 1)),
('Woodard', 'Sutton', 'male', 'woodardsutton@exoswitch.com', '+1 (861) 497-3663', (select id from roles where label = 'AGENT'), (select id from address where city = 'YAOUNDE' limit 1)),
('Golden', 'Sweet', 'male', 'goldensweet@exoswitch.com', '+1 (867) 527-3172', (select id from roles where label = 'ADMINISTRATOR'), null),
('Kelly', 'Monroe', 'female', 'kellymonroe@exoswitch.com', '+1 (824) 518-2986', (select id from roles where label = 'PUBLIC'), (select id from address where country = 'FRANCE' and City = 'TOULOUSE' limit 1)),
('Lourdes', 'Phillips', 'female', 'lourdesphillips@exoswitch.com', '+1 (947) 568-3462', (select id from roles where label = 'ADMINISTRATOR'), (select id from address where city = 'LILLE' limit 1)),
('Todd', 'Roy', 'male', 'toddroy@exoswitch.com', '+1 (824) 532-3233', (select id from roles where label = 'AGENT'), (select id from address where city = 'MARSEILLE' limit 1)),
('Vang', 'Beasley', 'male', 'vangbeasley@exoswitch.com', '+1 (987) 462-2120', (select id from roles where label = 'ADMINISTRATOR'), (select id from address where city = 'NANTES' limit 1));

-- select * from profiles;