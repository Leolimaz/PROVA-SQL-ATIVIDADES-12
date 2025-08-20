CREATE TABLE Atores(
Id int primary key IDENTITY (1,1),
PrimeiroNome varchar(100) Not null,
UltimoNome varchar(100) not null,
Genero varchar(1) not null
);

CREATE TABLE Filmes(
Id int primary key IDENTITY (1,1),
Nome varchar(100) Not null,
Ano int not null,
Duracao int not null
);

CREATE TABLE FilmesGenero(
Id int primary key IDENTITY (1,1),
IdGenero int not null,
IdFilme int not null
);

CREATE TABLE Generos(
Id int primary key IDENTITY(1,1),
Genero varchar(20) not null
);

CREATE TABLE ElencoFilme(
Id int primary key IDENTITY(1,1),
IdAtor int not null,
IdFilme int not null,
Papel varchar(30) not null
);


-- =========================
-- TABELA: Atores
-- =========================
INSERT INTO Atores (PrimeiroNome, UltimoNome, Genero) VALUES
('Robert', 'Downey', 'M'),
('Scarlett', 'Johansson', 'F'),
('Chris', 'Evans', 'M'),
('Mark', 'Ruffalo', 'M'),
('Chris', 'Hemsworth', 'M'),
('Tom', 'Holland', 'M'),
('Gal', 'Gadot', 'F'),
('Natalie', 'Portman', 'F'),
('Zoe', 'Saldana', 'F'),
('Hugh', 'Jackman', 'M');

-- =========================
-- TABELA: Filmes
-- =========================
INSERT INTO Filmes (Nome, Ano, Duracao) VALUES
('Iron Man', 2008, 126),
('Avengers', 2012, 143),
('Thor', 2011, 115),
('Captain America: The First Avenger', 2011, 124),
('Doctor Strange', 2016, 115),
('Wonder Woman', 2017, 141),
('Spider-Man: Homecoming', 2017, 133),
('Guardians of the Galaxy', 2014, 121),
('Avengers: Endgame', 2019, 181),
('Logan', 2017, 137);
('De Volta para o Futuro', 1985, 116);


-- =========================
-- TABELA: Generos
-- =========================
INSERT INTO Generos (Genero) VALUES
('Ação'),
('Aventura'),
('Ficção Científica'),
('Drama'),
('Comédia'),
('Terror'),
('Romance'),
('Animação'),
('Fantasia'),
('Suspense');

-- =========================
-- TABELA: FilmesGenero
-- =========================
INSERT INTO FilmesGenero (IdGenero, IdFilme) VALUES
(1, 1), -- Iron Man - Ação
(3, 1), -- Iron Man - Ficção Científica
(1, 2), -- Avengers - Ação
(2, 2), -- Avengers - Aventura
(3, 2), -- Avengers - Ficção Científica
(1, 3), -- Thor - Ação
(9, 3), -- Thor - Fantasia
(1, 4), -- Capitão América - Ação
(2, 4), -- Capitão América - Aventura
(3, 4); -- Capitão América - Ficção Científica

-- =========================
-- TABELA: ElencoFilme
-- =========================
INSERT INTO ElencoFilme (IdAtor, IdFilme, Papel) VALUES
(1, 1, 'Tony Stark'),
(1, 2, 'Tony Stark'),
(2, 2, 'Natasha Romanoff'),
(3, 2, 'Steve Rogers'),
(4, 2, 'Bruce Banner'),
(5, 2, 'Thor'),
(6, 7, 'Peter Parker'),
(7, 6, 'Diana Prince'),
(8, 3, 'Jane Foster'),
(9, 8, 'Gamora');

-- Atividade 1 
SELECT Nome , Ano FROM Filmes


-- Atividade 2
SELECT Nome , Ano FROM Filmes
ORDER BY ANO ASC


-- Atividade 3
SELECT Nome , Ano , Duracao 
FROM Filmes
Where Filmes.Nome = 'De Volta Para o Futuro'


-- Atividade 4
SELECT * FROM Filmes
WHERE	Ano = 1997


-- Atividade 5
SELECT * FROM Filmes
WHERE	Ano > 2000


-- Atividade 6
SELECT * FROM Filmes
WHERE Duracao > 100 
AND Duracao < 150 
ORDER BY Duracao ASC 


-- Atividade 7

SELECT Ano , COUNT(*) AS QuantidadeFilmes
FROM Filmes
Group by Ano
Order by QuantidadeFilmes DESC



-- Atividade 8
SELECT PrimeiroNome , UltimoNome 
FROM Atores
WHERE Genero = 'M'



-- Atividade 9
SELECT PrimeiroNome , UltimoNome 
FROM Atores
WHERE Genero = 'F'
Order by PrimeiroNome


-- Atividade 10
SELECT Filmes.Nome , Generos.Genero
FROM Filmes
JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
JOIN Generos ON Generos.Id = FilmesGenero.IdGenero;


-- Atividade 11
SELECT Filmes.Nome , Generos.Genero
FROM Filmes
JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
JOIN Generos ON Generos.Id = FilmesGenero.IdGenero
WHERE Generos.Genero = 'Misterio'


-- Atividade 12
SELECT Filmes.Nome , Atores.PrimeiroNome ,Atores.UltimoNome , ElencoFilme.Papel
From Filmes
JOIN ElencoFilme ON Filmes.Id = ElencoFilme.IdFilme
JOIN Atores ON Atores.Id = ElencoFilme.IdAtor; 

