USE `db-naissance`;

-- selectionner certaines colonnes des tables address, roles et profiles en utilisant des alias
select p.first_name as prenom, p.last_name as nom, r.label as libelle, a.street as rue, a.zip as code, a.city as ville, a.country as pays
from profiles p
join address a on p.address_id = a.id
join roles r on p.roles_id = r.id 
