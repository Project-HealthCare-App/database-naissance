
USE `db-naissance`;

-- selectionner certaines colonnes des tables address et profiles en utilisant des alias
select p.first_name as prenom, p.last_name as nom, a.street as rue, a.zip as code, a.city as ville, a.country as pays
from profiles p

-- inner join address a on p.address_id = a.id ; -- tout les users avec les address

 -- left join address a on p.address_id = a.id ; -- tout les users sans et avec les address
 
  right join address a on p.address_id = a.id ; -- tout les users  avec les address y compris les addresses non attribué