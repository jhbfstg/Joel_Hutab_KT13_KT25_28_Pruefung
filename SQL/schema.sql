-- Stundenplan-Applikation Database Schema
-- Database-First approach for BZT Frauenfeld
-- Normalized to 3NF

-- Drop tables if they exist (for clean setup)
IF OBJECT_ID('Stundenplaneintrag', 'U') IS NOT NULL
    DROP TABLE Stundenplaneintrag;
IF OBJECT_ID('Klasse', 'U') IS NOT NULL
    DROP TABLE Klasse;
IF OBJECT_ID('Lehrer', 'U') IS NOT NULL
    DROP TABLE Lehrer;
IF OBJECT_ID('Zimmer', 'U') IS NOT NULL
    DROP TABLE Zimmer;

-- Create Klasse table
CREATE TABLE Klasse (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Code NVARCHAR(50) NOT NULL UNIQUE
);

-- Create Lehrer table
CREATE TABLE Lehrer (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

-- Create Zimmer table
CREATE TABLE Zimmer (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Bezeichnung NVARCHAR(100) NOT NULL UNIQUE
);

-- Create Stundenplaneintrag table
CREATE TABLE Stundenplaneintrag (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    KlasseId INT NOT NULL,
    LehrerId INT NOT NULL,
    ZimmerId INT NOT NULL,
    Datum DATE NOT NULL,
    Uhrzeit TIME NOT NULL,
    Aufgabenstellung NVARCHAR(MAX),
    CONSTRAINT FK_Stundenplaneintrag_Klasse FOREIGN KEY (KlasseId) REFERENCES Klasse(Id),
    CONSTRAINT FK_Stundenplaneintrag_Lehrer FOREIGN KEY (LehrerId) REFERENCES Lehrer(Id),
    CONSTRAINT FK_Stundenplaneintrag_Zimmer FOREIGN KEY (ZimmerId) REFERENCES Zimmer(Id)
);

-- Create unique index to prevent duplicate entries for same Klasse, Datum, and Uhrzeit
CREATE UNIQUE INDEX IX_Stundenplaneintrag_Klasse_Datum_Uhrzeit 
    ON Stundenplaneintrag(KlasseId, Datum, Uhrzeit);

-- Insert sample data for testing
INSERT INTO Klasse (Code) VALUES 
    ('INF22'),
    ('INF23'),
    ('BMT21');

INSERT INTO Lehrer (Name) VALUES 
    ('Max Mustermann'),
    ('Anna Schmidt'),
    ('Peter Müller');

INSERT INTO Zimmer (Bezeichnung) VALUES 
    ('A101'),
    ('A102'),
    ('B201'),
    ('B202');

