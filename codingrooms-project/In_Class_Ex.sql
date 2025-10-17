-- In-class Lab: Paper to SQL
-- Nice Hirwa, Gabriel Leung, Bailey Fong

DROP DATABASE IF EXISTS Library;
CREATE DATABASE Library;
USE Library;

CREATE TABLE Patron (
    ID INT AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Village VARCHAR(50),
    Phone CHAR(10),
    Card SMALLINT NOT NULL UNIQUE,
    PRIMARY KEY (ID)
);

CREATE TABLE Book (
    callNo VARCHAR(10) NOT NULL,
    Title VARCHAR(50),
    Author VARCHAR (50),
    Language CHAR(2),
    Year SMALLINT,
    CHECK (Year BETWEEN 1900 AND 2025),
    PRIMARY KEY (callNo)
);

CREATE TABLE Loans (
    Id INT AUTO_INCREMENT NOT NULL,
    dateOut DATE,
    dueDate DATE,
    dateReturned DATE,
    Notes VARCHAR(50),
    PatronRef SMALLINT NOT NULL,
    BookRef VARCHAR(10),
    PRIMARY KEY (ID),
    FOREIGN KEY (PatronRef) REFERENCES Patron(Card)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,
    FOREIGN KEY (bookRef) REFERENCES Book(callNo)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- SHOW TABLES;
-- SHOW COLUMNS FROM Patron;
-- SHOW COLUMNS FROM Book;
-- SHOW COLUMNS FROM Loans;


INSERT INTO PATRON (Name, Village,Phone,Card)
VALUES ('Aline U.', 'Nyamirambo', '0788121334', 1453),
('Jean Bosco M.', 'Kicukiro','0783555210', 1454),
('Eric Mugenzi', 'Nyamirambo',NULL, 1455),
('Claudine I.' ,'Gikondo','0786090090',1456),
('Mugisha P.', 'Kimironko', '0782333999',1457),
('Uwimana Grace','Nyamirambo', '0788121334', 1458),
('Alice N.','Nyamirambo', '0781777444', 1459),
('David K.','Remera','0780000123', 1460),
('Aline U.','Nyamirambo','0788121334', 1460),
('Iradukunda P.','Kinyinya','0785999888', 1461),
('Jack (nickname)','Nyamirambo', NULL,1462),  
('Claudine I.','Gikondo','0786090090', 1456)
ON DUPLICATE KEY UPDATE
  Name = Name;

INSERT INTO Book (CallNo, Title, Author, Language, Year) 
VALUES ('RWA-001', 'Iby’ingenzi ku Bukungu','Ndahiro','rw', 2018),
('RWA-002', 'Kinyarwanda Grammar Basics','Uwizeyimana','rw', 2012),
('ENG-010', 'Practical SQL','DeBarros','en', 2019),
('ENG-011', 'SQL Antipatterns','Karwin','en', 2010),
('FR-101',  'Introduction aux Bases de Données','Durand','fr', 2009),
('RWA-003', 'Amateka y’u Rwanda','Mukasonga','rw', 2015),
('ENG-012', 'Data Management for Devs',NULL,'en', 2024),
('ENG-010', 'Practical SQL','DeBarros','en', 2019), 
('RWA-004', 'Gusoma Neza','Niyonzima','rw', 2001),
('MISC-7',  NULL,'Unknown','en', 1998),
('FR-102',  'Bases de Données Avancées','Martin','fr', NULL),
('RWA-005', 'Ibitekerezo by’Urubyiruko','Uwimana','rw', 2013)
ON DUPLICATE KEY UPDATE
  CallNo = CallNo;

INSERT INTO Loans (dateOut, dueDate, dateReturned, PatronRef, BookRef, Notes)
VALUES ('2025-09-01','2025-09-12',NULL,1453,'RWA-001',NULL),
('2025-09-02', '2025-09-16',NULL,1462,'ENG-010','nickname only'),
('2025-09-03','2025-09-17','2025-09-10',1456, 'FR-101','returned early'),
('2025-09-04','2025-09-18',NULL,1457,'ENG-012',NULL),
('2025-09-05','2025-09-19','2025-09-03',1454,'RWA-003','return before borrow?'),
('2025-09-06','2025-09-20',NULL,1460,'ENG-010',NULL),
('2025-09-08','2025-09-22',NULL,1458,'RWA-004',NULL),
('2025-09-09','2025-09-23',NULL,1459,'MISC-7','book title missing'),
('2025-09-10','2025-09-24',NULL,1460,'ENG-010','duplicate call no case'),
('2025-09-11','2025-09-25',NULL,1456,'FR-102','suspicious future year'),
('2025-09-13','2025-09-27','2025-09-26',1459,'RWA-005',NULL),
('2025-09-14','2025-09-28',NULL,1456,'ENG-011',NULL)
ON DUPLICATE KEY UPDATE
  dateOut = dateOut;

