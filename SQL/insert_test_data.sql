-- Insert Test Data for Stundenplan App
-- Run this script to add sample data for testing

-- Clear existing data (optional - comment out if you want to keep existing data)
-- DELETE FROM Stundenplaneintrag;
-- DELETE FROM Klasse;
-- DELETE FROM Lehrer;
-- DELETE FROM Zimmer;

-- Insert Klassen
IF NOT EXISTS (SELECT 1 FROM Klasse WHERE Code = 'INF22')
    INSERT INTO Klasse (Code) VALUES ('INF22');
IF NOT EXISTS (SELECT 1 FROM Klasse WHERE Code = 'INF23')
    INSERT INTO Klasse (Code) VALUES ('INF23');
IF NOT EXISTS (SELECT 1 FROM Klasse WHERE Code = 'BMT21')
    INSERT INTO Klasse (Code) VALUES ('BMT21');
IF NOT EXISTS (SELECT 1 FROM Klasse WHERE Code = 'BMT22')
    INSERT INTO Klasse (Code) VALUES ('BMT22');

-- Insert Lehrer
IF NOT EXISTS (SELECT 1 FROM Lehrer WHERE Name = 'Max Mustermann')
    INSERT INTO Lehrer (Name) VALUES ('Max Mustermann');
IF NOT EXISTS (SELECT 1 FROM Lehrer WHERE Name = 'Anna Schmidt')
    INSERT INTO Lehrer (Name) VALUES ('Anna Schmidt');
IF NOT EXISTS (SELECT 1 FROM Lehrer WHERE Name = 'Peter Müller')
    INSERT INTO Lehrer (Name) VALUES ('Peter Müller');
IF NOT EXISTS (SELECT 1 FROM Lehrer WHERE Name = 'Lisa Weber')
    INSERT INTO Lehrer (Name) VALUES ('Lisa Weber');

-- Insert Zimmer
IF NOT EXISTS (SELECT 1 FROM Zimmer WHERE Bezeichnung = 'A101')
    INSERT INTO Zimmer (Bezeichnung) VALUES ('A101');
IF NOT EXISTS (SELECT 1 FROM Zimmer WHERE Bezeichnung = 'A102')
    INSERT INTO Zimmer (Bezeichnung) VALUES ('A102');
IF NOT EXISTS (SELECT 1 FROM Zimmer WHERE Bezeichnung = 'B201')
    INSERT INTO Zimmer (Bezeichnung) VALUES ('B201');
IF NOT EXISTS (SELECT 1 FROM Zimmer WHERE Bezeichnung = 'B202')
    INSERT INTO Zimmer (Bezeichnung) VALUES ('B202');
IF NOT EXISTS (SELECT 1 FROM Zimmer WHERE Bezeichnung = 'C301')
    INSERT INTO Zimmer (Bezeichnung) VALUES ('C301');

-- Insert Stundenplaneinträge
-- Get IDs dynamically
DECLARE @KlasseId1 INT = (SELECT KlasseId FROM Klasse WHERE Code = 'INF22');
DECLARE @KlasseId2 INT = (SELECT KlasseId FROM Klasse WHERE Code = 'INF23');
DECLARE @KlasseId3 INT = (SELECT KlasseId FROM Klasse WHERE Code = 'BMT21');

DECLARE @LehrerId1 INT = (SELECT LehrerId FROM Lehrer WHERE Name = 'Max Mustermann');
DECLARE @LehrerId2 INT = (SELECT LehrerId FROM Lehrer WHERE Name = 'Anna Schmidt');
DECLARE @LehrerId3 INT = (SELECT LehrerId FROM Lehrer WHERE Name = 'Peter Müller');
DECLARE @LehrerId4 INT = (SELECT LehrerId FROM Lehrer WHERE Name = 'Lisa Weber');

DECLARE @ZimmerId1 INT = (SELECT ZimmerId FROM Zimmer WHERE Bezeichnung = 'A101');
DECLARE @ZimmerId2 INT = (SELECT ZimmerId FROM Zimmer WHERE Bezeichnung = 'A102');
DECLARE @ZimmerId3 INT = (SELECT ZimmerId FROM Zimmer WHERE Bezeichnung = 'B201');
DECLARE @ZimmerId4 INT = (SELECT ZimmerId FROM Zimmer WHERE Bezeichnung = 'B202');

-- Insert sample entries for today and next few days
IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId1 AND Datum = CAST(GETDATE() AS DATE) AND Uhrzeit = '08:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId1, @LehrerId1, @ZimmerId1, CAST(GETDATE() AS DATE), '08:00:00', 'Programmierung Grundlagen');

IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId1 AND Datum = CAST(GETDATE() AS DATE) AND Uhrzeit = '10:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId1, @LehrerId2, @ZimmerId2, CAST(GETDATE() AS DATE), '10:00:00', 'Datenbanken');

IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId2 AND Datum = CAST(GETDATE() AS DATE) AND Uhrzeit = '08:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId2, @LehrerId3, @ZimmerId3, CAST(GETDATE() AS DATE), '08:00:00', 'Webentwicklung');

-- Tomorrow
IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId2 AND Datum = DATEADD(day, 1, CAST(GETDATE() AS DATE)) AND Uhrzeit = '09:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId2, @LehrerId1, @ZimmerId1, DATEADD(day, 1, CAST(GETDATE() AS DATE)), '09:00:00', 'Algorithmen und Datenstrukturen');

IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId3 AND Datum = DATEADD(day, 1, CAST(GETDATE() AS DATE)) AND Uhrzeit = '11:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId3, @LehrerId4, @ZimmerId4, DATEADD(day, 1, CAST(GETDATE() AS DATE)), '11:00:00', 'Projektmanagement');

-- Day after tomorrow
IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId1 AND Datum = DATEADD(day, 2, CAST(GETDATE() AS DATE)) AND Uhrzeit = '13:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId1, @LehrerId2, @ZimmerId2, DATEADD(day, 2, CAST(GETDATE() AS DATE)), '13:00:00', 'Software Engineering');

IF NOT EXISTS (SELECT 1 FROM Stundenplaneintrag WHERE KlasseId = @KlasseId3 AND Datum = DATEADD(day, 2, CAST(GETDATE() AS DATE)) AND Uhrzeit = '14:00:00')
    INSERT INTO Stundenplaneintrag (KlasseId, LehrerId, ZimmerId, Datum, Uhrzeit, Aufgabenstellung)
    VALUES (@KlasseId3, @LehrerId3, @ZimmerId3, DATEADD(day, 2, CAST(GETDATE() AS DATE)), '14:00:00', 'Netzwerktechnik');

PRINT 'Test data inserted successfully!';
PRINT 'Check the Stundenplan page to see the entries with Edit/Delete buttons.';

