-- Polska collacja bazy: teksty z polskimi znakami (np. 'Wrocław', 'nieopłacona')
-- zapisują się poprawnie niezależnie od domyślnej collacji serwera.
IF DB_ID('biuro_podrozy') IS NULL
    CREATE DATABASE biuro_podrozy COLLATE Polish_100_CI_AS;
GO

USE biuro_podrozy;
GO



CREATE TABLE Destynacje (
    Id_destynacji INT IDENTITY(1,1) PRIMARY KEY,
    Kraj NVARCHAR(50) NOT NULL CHECK (
        Kraj COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Kraj COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ -]%'
    ),
    Region NVARCHAR(100) CHECK (Region COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ -]%'),
    Miasto NVARCHAR(50) NOT NULL CHECK (Miasto COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ .-]%'),

    CONSTRAINT UQ_Destynacje UNIQUE (Kraj, Region, Miasto)
);
GO

CREATE TABLE Hotele (
    Id_hotelu INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa NVARCHAR(100) NOT NULL CHECK (
        Nazwa COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ0-9]%' 
        AND Nazwa COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 .,*-]%'
    ),
    Standard INT NOT NULL CHECK (Standard BETWEEN 1 AND 5),
    Adres NVARCHAR(150) NOT NULL CHECK (Adres COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 .,/-]%'),
    Certyfikat_wspolpracy NVARCHAR(20) NOT NULL DEFAULT 'aktywny' CHECK (Certyfikat_wspolpracy IN ('aktywny', 'wygasł')),

    CONSTRAINT UQ_Hotele UNIQUE (Nazwa, Adres)
);
GO

CREATE TABLE Piloci (
    Id_pilota INT IDENTITY(1,1) PRIMARY KEY,
    Imie NVARCHAR(50) NOT NULL CHECK (
        Imie COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Imie COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ ''-]%'
    ),
    Nazwisko NVARCHAR(70) NOT NULL CHECK (
        Nazwisko COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Nazwisko COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ ''-]%'
    ),
    Email VARCHAR(100) CHECK (Email LIKE '%_@__%.__%'),
    Telefon VARCHAR(20) UNIQUE NOT NULL CHECK (
        Telefon NOT LIKE '%[^0-9+]%' 
        AND Telefon NOT LIKE '_%+%'
    ),
    Data_zatrudnienia DATE NOT NULL CHECK (Data_zatrudnienia <= GETDATE()),
    Status_pilota NVARCHAR(30) NOT NULL CHECK (Status_pilota IN ('aktywny','niedostępny','zakończona współpraca'))
);
GO

CREATE TABLE Transporty (
    Numer_transportu VARCHAR(30) PRIMARY KEY, -- Klucz naturalny
    Typ_transportu NVARCHAR(20) NOT NULL CHECK (Typ_transportu IN ('autokar', 'samolot', 'prom', 'pociąg')),
    Przewoznik NVARCHAR(60) NOT NULL CHECK (
        Przewoznik COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ0-9]%' 
        AND Przewoznik COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 .,-]%'
    ),
    Miejsce_poczatkowe NVARCHAR(50) NOT NULL CHECK (
        Miejsce_poczatkowe COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Miejsce_poczatkowe COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 ]%'
    ),
    Miejsce_docelowe NVARCHAR(50) NOT NULL CHECK (
        Miejsce_docelowe COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Miejsce_docelowe COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 ]%'
    ),
    Data_wyjazdu DATETIME NOT NULL,
    Data_przyjazdu DATETIME NOT NULL,
    
    CONSTRAINT CK_Transport_Daty CHECK (Data_przyjazdu >= Data_wyjazdu),
    CONSTRAINT CK_Numer_Transportu CHECK (Numer_transportu COLLATE Latin1_General_BIN2 NOT LIKE '%[^A-Z0-9]%')
);
GO

CREATE TABLE Dane_Osobowe (
    Id_osoby INT IDENTITY(1,1) PRIMARY KEY,
    Imie NVARCHAR(50) NOT NULL CHECK (
        Imie COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Imie COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ ''-]%'
    ),
    Nazwisko NVARCHAR(70) NOT NULL CHECK (
        Nazwisko COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ]%' 
        AND Nazwisko COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ ''-]%'
    ),
    Email VARCHAR(100) CHECK (Email LIKE '%_@__%.__%'),
    Nr_telefonu VARCHAR(20) CHECK (
        Nr_telefonu NOT LIKE '%[^0-9+]%' 
        AND Nr_telefonu NOT LIKE '_%+%'
    ),
    Data_urodzenia DATE NOT NULL CHECK (Data_urodzenia <= GETDATE()),

    CONSTRAINT UQ_Dane UNIQUE (Imie, Nazwisko, Data_urodzenia)
);
GO



CREATE TABLE Wycieczki (
    Kod_wycieczki VARCHAR(20) PRIMARY KEY CHECK (
        LEN(Kod_wycieczki) >= 5
        AND Kod_wycieczki COLLATE Latin1_General_BIN2 NOT LIKE '%[^A-Z0-9]%'
    ),
    Nazwa NVARCHAR(120) NOT NULL CHECK (
        Nazwa COLLATE Latin1_General_BIN2 LIKE '[A-ZĄĆĘŁŃÓŚŹŻ0-9]%' 
        AND Nazwa COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 .,-]%'
    ),
    Opis NVARCHAR(1000) CHECK (Opis COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ0-9 .,:''-]%'),
    Status_wycieczki NVARCHAR(20) NOT NULL CHECK (Status_wycieczki IN ('aktywna', 'planowana', 'archiwalna')),
    Id_destynacji INT NOT NULL REFERENCES Destynacje(Id_destynacji)
);
GO

CREATE TABLE Zakwaterowanie (
    Kod_wycieczki VARCHAR(20) NOT NULL REFERENCES Wycieczki(Kod_wycieczki) ON UPDATE CASCADE,
    Id_hotelu INT NOT NULL REFERENCES Hotele(Id_hotelu),
    Czas_trwania INT NOT NULL CHECK (Czas_trwania > 0),
    Cena_za_osobe DECIMAL(10,2) NOT NULL CHECK (Cena_za_osobe > 0),
    PRIMARY KEY (Kod_wycieczki, Id_hotelu)
);
GO

CREATE TABLE Terminy (
    Id_terminu INT IDENTITY(1,1) PRIMARY KEY,
    Data_wyjazdu DATE NOT NULL,
    Data_powrotu DATE NOT NULL,
    Status_terminu NVARCHAR(20) NOT NULL CHECK (Status_terminu IN ('planowany', 'aktywny', 'zakończony', 'odwołany')),
    -- Pula miejsc udostępnionych w terminie; wolne miejsca liczy widok V_DostepnoscTerminow
    Liczba_dostepnych_miejsc INT NOT NULL CHECK (Liczba_dostepnych_miejsc >= 0),
    Id_pilota INT NOT NULL REFERENCES Piloci(Id_pilota),
    Kod_wycieczki VARCHAR(20) NOT NULL,
    Id_hotelu INT NOT NULL,
    
    FOREIGN KEY (Kod_wycieczki, Id_hotelu) REFERENCES Zakwaterowanie(Kod_wycieczki, Id_hotelu) ON UPDATE CASCADE,
    CONSTRAINT CK_Termin_Daty CHECK (Data_powrotu >= Data_wyjazdu)
);
GO

CREATE TABLE Klienci (
    Id_osoby INT PRIMARY KEY REFERENCES Dane_Osobowe(Id_osoby),
    Login VARCHAR(30) NOT NULL UNIQUE CHECK (
        LEN(Login) >= 3
        AND Login COLLATE Latin1_General_BIN2 NOT LIKE '%[^a-zA-Z0-9_]%'
    )
);
GO

CREATE TABLE Uczestnicy (
    Id_osoby INT PRIMARY KEY REFERENCES Dane_Osobowe(Id_osoby),
    Typ_dokumentu NVARCHAR(30) NOT NULL CHECK (Typ_dokumentu IN ('dowód osobisty', 'paszport', 'inny dokument tożsamości'))
);
GO

CREATE TABLE Rezerwacje (
    Id_rezerwacji INT IDENTITY(1,1) PRIMARY KEY,
    Status_rezerwacji NVARCHAR(20) NOT NULL CHECK (Status_rezerwacji IN ('oczekująca', 'potwierdzona', 'anulowana', 'zrealizowana')),
    Cena_calkowita DECIMAL(10,2) NOT NULL CHECK (Cena_calkowita >= 0),
    Data_rezerwacji DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Id_terminu INT NOT NULL REFERENCES Terminy(Id_terminu),
    Id_osoby INT NOT NULL REFERENCES Klienci(Id_osoby)
);
GO

CREATE TABLE Platnosci (
    Nr_transakcji INT IDENTITY(1,1) PRIMARY KEY,
    Kwota DECIMAL(10,2) NOT NULL CHECK (Kwota > 0),
    Metoda_platnosci NVARCHAR(20),
    Status_platnosci NVARCHAR(20) NOT NULL CHECK (Status_platnosci IN ('nieopłacona', 'opłacona')),
    Data_planowana DATE NOT NULL,
    Data_wplaty DATE,
    Id_rezerwacji INT NOT NULL UNIQUE REFERENCES Rezerwacje(Id_rezerwacji) ON DELETE CASCADE,

    CONSTRAINT CK_Platnosci_Logika CHECK (
        (Status_platnosci = 'nieopłacona' AND Metoda_platnosci IS NULL AND Data_wplaty IS NULL)
        OR
        (Status_platnosci = 'opłacona' AND Metoda_platnosci IN ('gotówka', 'karta', 'przelew') AND Data_wplaty IS NOT NULL)
    )
);
GO



CREATE TABLE Rezerwacje_Transporty (
    Id_rezerwacji INT NOT NULL REFERENCES Rezerwacje(Id_rezerwacji) ON DELETE CASCADE,
    Numer_transportu VARCHAR(30) NOT NULL REFERENCES Transporty(Numer_transportu) ON UPDATE CASCADE,
    PRIMARY KEY (Id_rezerwacji, Numer_transportu)
);
GO

CREATE TABLE Rezerwacje_Uczestnicy (
    Id_rezerwacji INT NOT NULL REFERENCES Rezerwacje(Id_rezerwacji) ON DELETE CASCADE,
    Id_osoby INT NOT NULL REFERENCES Uczestnicy(Id_osoby),
    PRIMARY KEY (Id_rezerwacji, Id_osoby)
);
GO



-- Indeksy na kluczach obcych (SQL Server nie tworzy ich automatycznie)
CREATE INDEX IX_Wycieczki_Id_destynacji ON Wycieczki (Id_destynacji);
CREATE INDEX IX_Zakwaterowanie_Id_hotelu ON Zakwaterowanie (Id_hotelu);
CREATE INDEX IX_Terminy_Id_pilota ON Terminy (Id_pilota);
CREATE INDEX IX_Terminy_Zakwaterowanie ON Terminy (Kod_wycieczki, Id_hotelu);
CREATE INDEX IX_Rezerwacje_Id_terminu ON Rezerwacje (Id_terminu);
CREATE INDEX IX_Rezerwacje_Id_osoby ON Rezerwacje (Id_osoby);
CREATE INDEX IX_Rezerwacje_Transporty_Numer ON Rezerwacje_Transporty (Numer_transportu);
CREATE INDEX IX_Rezerwacje_Uczestnicy_Id_osoby ON Rezerwacje_Uczestnicy (Id_osoby);
GO



-- Wolne miejsca w terminie: pula miejsc minus uczestnicy rezerwacji, które nie są anulowane
CREATE VIEW V_DostepnoscTerminow AS
SELECT
    t.Id_terminu,
    t.Kod_wycieczki,
    t.Data_wyjazdu,
    t.Status_terminu,
    t.Liczba_dostepnych_miejsc,
    COUNT(ru.Id_osoby) AS Zajete_miejsca,
    t.Liczba_dostepnych_miejsc - COUNT(ru.Id_osoby) AS Wolne_miejsca
FROM Terminy t
LEFT JOIN Rezerwacje r
       ON r.Id_terminu = t.Id_terminu
      AND r.Status_rezerwacji <> 'anulowana'
LEFT JOIN Rezerwacje_Uczestnicy ru
       ON ru.Id_rezerwacji = r.Id_rezerwacji
GROUP BY t.Id_terminu, t.Kod_wycieczki, t.Data_wyjazdu, t.Status_terminu, t.Liczba_dostepnych_miejsc;
GO



-- Reguły dla terminów:
--  1) długość terminu musi zgadzać się z czasem trwania wariantu zakwaterowania,
--  2) pilot nie może prowadzić dwóch terminów, które nakładają się w czasie
--     (powrót z jednego terminu i wyjazd na kolejny tego samego dnia jest dozwolony),
--  3) pula miejsc nie może spaść poniżej liczby zapisanych uczestników.
CREATE TRIGGER TR_Terminy_Kontrola
ON Terminy
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Zakwaterowanie z
          ON z.Kod_wycieczki = i.Kod_wycieczki
         AND z.Id_hotelu = i.Id_hotelu
        WHERE DATEDIFF(DAY, i.Data_wyjazdu, i.Data_powrotu) <> z.Czas_trwania
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, N'Długość terminu nie zgadza się z czasem trwania wycieczki (Zakwaterowanie.Czas_trwania).', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Terminy t
          ON t.Id_pilota = i.Id_pilota
         AND t.Id_terminu <> i.Id_terminu
         AND t.Status_terminu <> 'odwołany'
         AND t.Data_wyjazdu < i.Data_powrotu
         AND i.Data_wyjazdu < t.Data_powrotu
        WHERE i.Status_terminu <> 'odwołany'
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50002, N'Pilot prowadzi już inny termin w tym samym czasie.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM V_DostepnoscTerminow v
        JOIN inserted i ON i.Id_terminu = v.Id_terminu
        WHERE v.Wolne_miejsca < 0
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50003, N'Pula miejsc w terminie jest mniejsza niż liczba zapisanych uczestników.', 1;
    END;
END;
GO



-- Na termin nie można zapisać więcej uczestników, niż wynosi pula miejsc
CREATE TRIGGER TR_RezerwacjeUczestnicy_LimitMiejsc
ON Rezerwacje_Uczestnicy
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM V_DostepnoscTerminow v
        WHERE v.Wolne_miejsca < 0
          AND v.Id_terminu IN (
              SELECT r.Id_terminu
              FROM inserted i
              JOIN Rezerwacje r ON r.Id_rezerwacji = i.Id_rezerwacji
          )
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50004, N'Brak wolnych miejsc w wybranym terminie.', 1;
    END;
END;
GO



-- Ta sama kontrola przy przeniesieniu rezerwacji na inny termin
-- albo przywróceniu anulowanej rezerwacji
CREATE TRIGGER TR_Rezerwacje_LimitMiejsc
ON Rezerwacje
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT (UPDATE(Id_terminu) OR UPDATE(Status_rezerwacji))
        RETURN;

    IF EXISTS (
        SELECT 1
        FROM V_DostepnoscTerminow v
        WHERE v.Wolne_miejsca < 0
          AND v.Id_terminu IN (SELECT Id_terminu FROM inserted)
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50004, N'Brak wolnych miejsc w wybranym terminie.', 1;
    END;
END;
GO
