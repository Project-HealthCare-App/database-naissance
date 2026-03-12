-- utiliser la base de donnée créer
USE `db-naissance`;

-- =====================
-- ROLES
-- =====================
insert into roles (label, descriptions)
values
('ADMINISTRATOR', 'Gestionnaire de lapplication'),
('AGENT', 'employer de mairie'),
('PUBLIC', 'civil');

-- =====================
-- ADDRESS
-- =====================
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
('31 AVENUE BONANDJO', '1400', 'DOUALA', 'CAMEROUN'),
('22 RUE PRINCIPALE', '75010', 'PARIS', 'FRANCE'),
('10 RUE CENTRALE', '33000', 'BORDEAUX', 'FRANCE');

-- =====================
-- STATUS
-- =====================
insert into status (label)
values
('NEW'),
('ON_GOING'),
('VALIDATED'),
('REJECTED');

-- =====================
-- COMPANY
-- =====================
insert into company (name, address_id)
values
('Clinique Saint Pierre', (select id from address where city='LYON' limit 1)),
('Hopital Central', (select id from address where city='PARIS' limit 1)),
('Clinique Bonapriso', (select id from address where city='DOUALA' limit 1)),
('Centre Medical Yaounde', (select id from address where city='YAOUNDE' limit 1));

-- =====================
-- CITY HALL
-- =====================
insert into city_hall (name, address_id)
values
('Mairie Lyon', (select id from address where city='LYON' limit 1)),
('Mairie Marseille', (select id from address where city='MARSEILLE' limit 1)),
('Mairie Douala', (select id from address where city='DOUALA' limit 1)),
('Mairie Yaounde', (select id from address where city='YAOUNDE' limit 1));

-- =====================
-- PROFILES
-- =====================
insert into profiles (first_name, last_name, gender, email, phone, roles_id, address_id) 
values 
('Fanny', 'Dale', 'female', 'fannydale@exoswitch.com', '+1 8665623793', 
(select id from roles where label='PUBLIC'),
(select id from address where city='DOUALA' limit 1)),

('Vasquez', 'Weiss', 'male', 'vasquezweiss@exoswitch.com', '+1 9684312373',
(select id from roles where label='AGENT'),
null),

('Shannon', 'Noel', 'male', 'shannonnoel@exoswitch.com', '+1 8094142531',
(select id from roles where label='ADMINISTRATOR'),
(select id from address where city='STRASBOURG' limit 1)),

('Price', 'Donovan', 'male', 'pricedonovan@exoswitch.com', '+1 9075813762',
(select id from roles where label='PUBLIC'),
(select id from address where city='NICE' limit 1)),

('Woodard', 'Sutton', 'male', 'woodardsutton@exoswitch.com', '+1 8614973663',
(select id from roles where label='AGENT'),
(select id from address where city='YAOUNDE' limit 1)),

('Golden', 'Sweet', 'male', 'goldensweet@exoswitch.com', '+1 8675273172',
(select id from roles where label='ADMINISTRATOR'),
null),

('Kelly', 'Monroe', 'female', 'kellymonroe@exoswitch.com', '+1 8245182986',
(select id from roles where label='PUBLIC'),
(select id from address where city='TOULOUSE' limit 1)),

('Lourdes', 'Phillips', 'female', 'lourdesphillips@exoswitch.com', '+1 9475683462',
(select id from roles where label='ADMINISTRATOR'),
(select id from address where city='LILLE' limit 1)),

('Todd', 'Roy', 'male', 'toddroy@exoswitch.com', '+1 8245323233',
(select id from roles where label='AGENT'),
(select id from address where city='MARSEILLE' limit 1)),

('Vang', 'Beasley', 'male', 'vangbeasley@exoswitch.com', '+1 9874622120',
(select id from roles where label='ADMINISTRATOR'),
(select id from address where city='NANTES' limit 1));

-- =====================
-- BIRTHS
-- =====================
insert into births (name, company_id)
values
('Hopital Central Paris', (select id from company where name='Hopital Central' limit 1)),
('Clinique Saint Pierre', (select id from company where name='Clinique Saint Pierre' limit 1)),
('Clinique Bonapriso', (select id from company where name='Clinique Bonapriso' limit 1));

-- =====================
-- DECLARATIONS
-- =====================
insert into declarations (status_id, company_id, profiles_id)
values
((select id from status where label='ON_GOING'), 
(select id from company where name='Hopital Central' limit 1),
(select id from profiles where email='fannydale@exoswitch.com')),

((select id from status where label='VALIDATED'), 
(select id from company where name='Clinique Saint Pierre' limit 1),
(select id from profiles where email='kellymonroe@exoswitch.com'));

-- =====================
-- REQUESTS
-- =====================
insert into requests (status_id, company_id, profiles_id)
values
((select id from status where label='ON_GOING'),
(select id from company where name='Clinique Bonapriso' limit 1),
(select id from profiles where email='woodardsutton@exoswitch.com')),

((select id from status where label='REJECTED'),
(select id from company where name='Centre Medical Yaounde' limit 1),
(select id from profiles where email='toddroy@exoswitch.com'));


-- Afficher declaration 
select d.id AS declaration_id, s.label AS status, c.name AS company,
p.first_name, p.last_name, p.email,
d.creation

FROM declarations d JOIN status s ON d.status_id = s.id

JOIN company c ON d.company_id = c.id

JOIN profiles p ON d.profiles_id = p.id;

-- Afficher demande
select r.id AS request_id, s.label AS status, c.name AS company,
p.first_name, p.last_name, p.email,
r.creation

FROM requests r JOIN status s ON r.status_id = s.id

JOIN company c ON r.company_id = c.id

JOIN profiles p ON r.profiles_id = p.id;