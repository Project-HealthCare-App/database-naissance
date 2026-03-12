-- utiliser la base de donnée créer
USE `db-naissance`;

create table profiles (
	id int auto_increment,
    first_name varchar (512),
    last_name varchar (512),
    gender varchar (100),
    email varchar (200),
    phone varchar (200),
    primary key (id)
);


INSERT INTO profiles (first_name, last_name, gender, email, phone) 
VALUES 
('Fanny', 'Dale', 'female', 'fannydale@exoswitch.com', '+1 (866) 562-3793'),
('Vasquez', 'Weiss', 'male', 'vasquezweiss@exoswitch.com', '+1 (968) 431-2373'),
('Shannon', 'Noel', 'male', 'shannonnoel@exoswitch.com', '+1 (809) 414-2531'),
('Price', 'Donovan', 'male', 'pricedonovan@exoswitch.com', '+1 (907) 581-3762'),
('Woodard', 'Sutton', 'male', 'woodardsutton@exoswitch.com', '+1 (861) 497-3663'),
('Golden', 'Sweet', 'male', 'goldensweet@exoswitch.com', '+1 (867) 527-3172'),
('Kelly', 'Monroe', 'female', 'kellymonroe@exoswitch.com', '+1 (824) 518-2986'),
('Lourdes', 'Phillips', 'female', 'lourdesphillips@exoswitch.com', '+1 (947) 568-3462'),
('Todd', 'Roy', 'male', 'toddroy@exoswitch.com', '+1 (824) 532-3233'),
('Vang', 'Beasley', 'male', 'vangbeasley@exoswitch.com', '+1 (987) 462-2120'),
('Deann', 'Mcdowell', 'female', 'deannmcdowell@exoswitch.com', '+1 (917) 515-3014'),
('Sloan', 'Bailey', 'male', 'sloanbailey@exoswitch.com', '+1 (981) 497-3070');

select *
from profiles
