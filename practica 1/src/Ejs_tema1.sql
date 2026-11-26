DROP TABLE IF EXISTS ParaiZooHuesped;

CREATE TABLE ParaiZooHuesped (
    animal VARCHAR(50),
    sexo VARCHAR(6),
    fecha_nacimiento DATE,
    especie VARCHAR(9),
    incorporacion DATE,
    peso_comida FLOAT,
    jaula INT,
    peso_animal FLOAT
);

INSERT INTO ParaiZooHuesped
VALUES ('Parches', 'Macho', '2017-09-20', 'herbívoro', '2019-09-13', 0.25, 24, 1.5);

INSERT INTO ParaiZooHuesped
VALUES('Spirit', 'Macho', '2009-08-07', 'herbívoro', '2019-10-02' ,3, 15, 230);

INSERT INTO ParaiZooHuesped
VALUES('Perla', 'Hembra', '2018-09-21', 'herbívoro', '2019-10-02' ,0.5, 23, 42);

INSERT INTO ParaiZooHuesped
VALUES('Fresa', 'Hembra', NULL, 'carnívoro', '2019-11-20', 4, 31, 42);

INSERT INTO ParaiZooHuesped
VALUES('Nilo', 'Macho', NULL, 'carnívoro', '2019-12-12', 5, 47, 44);


SELECT * FROM ParaiZooHuesped;





