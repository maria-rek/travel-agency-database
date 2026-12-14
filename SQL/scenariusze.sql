USE biuro_podrozy;
GO

/* Zapytania do scenariuszy z ERD/analiza.md (sekcja e).
   Parametry X, Y, Z, W z analizy są zmiennymi na początku każdego zapytania,
   z przykładowymi wartościami dopasowanymi do danych z insert.sql.
*/


/* ZAPYTANIE 1:
   Nazwy wycieczek, nazwy hoteli, daty wyjazdu oraz liczba wolnych miejsc dla terminów,
   w których kraj destynacji jest równy X, a standard hotelu wynosi Y, o ile są jeszcze wolne miejsca.
*/
DECLARE @Kraj NVARCHAR(50) = N'Włochy';   -- X
DECLARE @Standard INT = 4;                -- Y

SELECT
    w.Nazwa AS Wycieczka,
    h.Nazwa AS Hotel,
    t.Data_wyjazdu,
    v.Wolne_miejsca
FROM Terminy t
JOIN V_DostepnoscTerminow v ON v.Id_terminu = t.Id_terminu
JOIN Hotele h ON h.Id_hotelu = t.Id_hotelu
JOIN Wycieczki w ON w.Kod_wycieczki = t.Kod_wycieczki
JOIN Destynacje d ON d.Id_destynacji = w.Id_destynacji
WHERE d.Kraj = @Kraj
  AND h.Standard = @Standard
  AND v.Wolne_miejsca > 0
ORDER BY t.Data_wyjazdu;
GO


/* ZAPYTANIE 2:
   Dane kontaktowe klienta, numer rezerwacji oraz kwota płatności dla rezerwacji,
   których data wyjazdu mieści się między X a Y, a płatność ma status 'nieopłacona'.
   Anulowane rezerwacje są pomijane.
*/
DECLARE @Od DATE = '2027-03-01';   -- X
DECLARE @Do DATE = '2027-09-30';   -- Y

SELECT
    os.Imie,
    os.Nazwisko,
    os.Nr_telefonu,
    os.Email,
    r.Id_rezerwacji,
    p.Kwota
FROM Rezerwacje r
JOIN Terminy t ON t.Id_terminu = r.Id_terminu
JOIN Platnosci p ON p.Id_rezerwacji = r.Id_rezerwacji
JOIN Dane_Osobowe os ON os.Id_osoby = r.Id_osoby
WHERE t.Data_wyjazdu BETWEEN @Od AND @Do
  AND p.Status_platnosci = 'nieopłacona'
  AND r.Status_rezerwacji <> 'anulowana'
ORDER BY t.Data_wyjazdu;
GO


/* ZAPYTANIE 3:
   Przewoźnik, numer transportu oraz godziny wyjazdu i przyjazdu dla połączeń typu X
   z miejsca Y do miejsca Z w dniu W.
*/
DECLARE @Typ NVARCHAR(20) = N'samolot';     -- X
DECLARE @Skad NVARCHAR(50) = N'Warszawa';   -- Y
DECLARE @Dokad NVARCHAR(50) = N'Rzym';      -- Z
DECLARE @Dzien DATE = '2027-05-20';         -- W

SELECT
    Przewoznik,
    Numer_transportu,
    Data_wyjazdu,
    Data_przyjazdu
FROM Transporty
WHERE Typ_transportu = @Typ
  AND Miejsce_poczatkowe = @Skad
  AND Miejsce_docelowe = @Dokad
  AND CAST(Data_wyjazdu AS DATE) = @Dzien
ORDER BY Data_wyjazdu;
GO


/* ZAPYTANIE 4:
   Nazwa wycieczki, nazwa hotelu, data wyjazdu oraz cena za osobę dla terminów
   rozpoczynających się między X a Y, w których cena za osobę nie przekracza Z.
*/
DECLARE @Od DATE = '2027-05-01';             -- X
DECLARE @Do DATE = '2027-08-31';             -- Y
DECLARE @MaksCena DECIMAL(10,2) = 3000.00;   -- Z

SELECT
    w.Nazwa AS Wycieczka,
    h.Nazwa AS Hotel,
    t.Data_wyjazdu,
    z.Cena_za_osobe
FROM Terminy t
JOIN Zakwaterowanie z ON z.Kod_wycieczki = t.Kod_wycieczki AND z.Id_hotelu = t.Id_hotelu
JOIN Wycieczki w ON w.Kod_wycieczki = t.Kod_wycieczki
JOIN Hotele h ON h.Id_hotelu = t.Id_hotelu
WHERE t.Data_wyjazdu BETWEEN @Od AND @Do
  AND z.Cena_za_osobe <= @MaksCena
ORDER BY z.Cena_za_osobe, t.Data_wyjazdu;
GO


/* ZAPYTANIE 5:
   Imię, nazwisko, telefon oraz e-mail pilota przypisanego do terminu wycieczki o kodzie X
   z datą wyjazdu Y.
*/
DECLARE @Kod VARCHAR(20) = 'ITROM002';   -- X
DECLARE @Wyjazd DATE = '2027-05-20';     -- Y

SELECT
    p.Imie,
    p.Nazwisko,
    p.Telefon,
    p.Email
FROM Terminy t
JOIN Piloci p ON p.Id_pilota = t.Id_pilota
WHERE t.Kod_wycieczki = @Kod
  AND t.Data_wyjazdu = @Wyjazd;
GO
