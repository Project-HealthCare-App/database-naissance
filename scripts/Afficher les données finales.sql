USE `db-naissance`;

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