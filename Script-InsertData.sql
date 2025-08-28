
-- Create Agenda Contacts
/*CREATE TABLE agenda_person (
    id_person SERIAL PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    second_name VARCHAR(20),
    first_lastname VARCHAR(20) NOT NULL,
    second_lastname VARCHAR(20),
    lastname_marriage VARCHAR(20),
    birthday DATE,
     birthday VARCHAR(100)
);*/

-- Insert person 1
INSERT INTO AGENDA_PERSON (first_name, second_name, first_lastname, second_lastname, lastname_marriage, birthday)
VALUES ('Juan','Alan', 'Perry','Smith','na', DATE '08-06-1996');

-- Insert person 2
INSERT INTO AGENDA_PERSON (first_name, second_name, first_lastname, second_lastname, lastname_marriage, birthday)
VALUES ('Maria','Juana', 'Thompson','Perez','Raptis', DATE '01-12-1990');

-- Insert person 3
INSERT INTO AGENDA_PERSON (first_name, second_name, first_lastname, second_lastname, lastname_marriage, birthday)
VALUES ('Oscar','Jack', 'Murph','na','na', DATE '02-22-1987');

-- Insert person 4
INSERT INTO AGENDA_PERSON (first_name, second_name, first_lastname, second_lastname, lastname_marriage, birthday)
VALUES ('Fran','Billis', 'Charm','na','na', DATE '03-11-1993');

