USE `db-naissance`;

select *
from ADRESS;

-- afficher pays
select country
from ADRESS;

-- afficher ville et pays
select city, country
from ADRESS;

-- afficher les address d'un pays
select *
from ADRESS
where country = 'FRANCE';

-- afficher les zip et city d'un pays
select zip, city
from ADRESS
where country = 'FRANCE';
