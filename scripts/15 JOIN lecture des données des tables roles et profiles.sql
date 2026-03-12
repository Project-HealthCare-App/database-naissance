USE `db-naissance`;

select * from profiles;
 
select * from roles;

select * from address;
  
 -- toutes les colonnes des table roles et profiles 
select * 
from profiles
join roles
on profiles.roles_id = roles.id ;

 -- toutes les colonnes des table address et profiles 
select * 
from profiles
join address
on profiles.address_id =address.id ;

-- selectionner certaines colonnes des tables roles et profiles en utilisant des alias
select p.first_name as prenom, p.last_name as nom, r.label as libelle
from profiles p
join roles r
on p.roles_id = r.id ;

-- selectionner certaines colonnes des tables address et profiles en utilisant des alias
select p.first_name as prenom, p.last_name as nom, a.street as rue, a.zip as code, a.city as ville, a.country as pays
from profiles p
join address a
on p.address_id = a.id ;

-- selectionner certaines colonnes des tables address, roles et profiles en utilisant des alias
select p.first_name as prenom, p.last_name as nom, r.label as libelle, a.street as rue, a.zip as code, a.city as ville, a.country as pays
from profiles p
join address a on p.address_id = a.id
join roles r on p.roles_id = r.id 
