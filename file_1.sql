CREATE DATABASE lab1;

CREATE TABLE clients(
    client_id INT AUTO_INCREMENT,
    first_name varchar(60),
    last_name varchar(60),
    email varchar(100),
    data_joined DATE
);

ALTER TABLE clients
ADD COLUMN status INT;

ALTER TABLE clients
ALTER COLUMN status TYPE BOOLEAN;

ALTER TABLE clients
ALTER COLUMN status SET DEFAULT 1;

ALTER TABLE clients
ADD CONSTRAINT clients_pk PRIMARY KEY(client_id);

CREATE TABLE orders(
    order_id INT AUTO_INCREMENT,
    order_name varchar(100),
    client_id INT

    CONSTRAINT foreign_key
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id)
);

DROP TABLE orders;

DROP DATABASE lab1;

