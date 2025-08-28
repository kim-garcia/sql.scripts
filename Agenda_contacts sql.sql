
-- Create Agenda Contacts
CREATE TABLE agenda_person (
    id_person SERIAL PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    second_name VARCHAR(20),
    first_lastname VARCHAR(20) NOT NULL,
    second_lastname VARCHAR(20),
    lastname_marriage VARCHAR(20),
    birthday DATE,
    work_place VARCHAR(100)
);

-- Create Table Telephones
CREATE TABLE agenda_telephones (
    id_telephone SERIAL PRIMARY KEY,
    area_code VARCHAR(5) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    type_of_phone VARCHAR(20)
);

-- Create Table Type of Address
CREATE TABLE type_ofaddress (
    id_type_ofaddress SERIAL PRIMARY KEY,
    description VARCHAR(100) NOT NULL
);

-- Create Addresses
CREATE TABLE agenda_addresses (
    id_address SERIAL PRIMARY KEY,
    address VARCHAR(50) NOT NULL,
    id_type_ofaddress INT NOT NULL,
    CONSTRAINT fk_address_type
        FOREIGN KEY (id_type_ofaddress) REFERENCES type_ofaddress(id_type_ofaddress)
);

-- Create pivot table: Person & Telephone
CREATE TABLE person_telephone (
    id_person INT,
    id_telephone INT,
    PRIMARY KEY (id_person, id_telephone),
    CONSTRAINT fk_pt_person FOREIGN KEY (id_person) REFERENCES agenda_person(id_person),
    CONSTRAINT fk_pt_telephone FOREIGN KEY (id_telephone) REFERENCES agenda_telephones(id_telephone)
);

-- Create pivot table: Person & Address
CREATE TABLE person_address (
    id_person_address SERIAL PRIMARY KEY,
    id_person INT NOT NULL,
    id_address INT NOT NULL,
    CONSTRAINT fk_pa_person FOREIGN KEY (id_person) REFERENCES agenda_person(id_person),
    CONSTRAINT fk_pa_address FOREIGN KEY (id_address) REFERENCES agenda_addresses(id_address)
);
