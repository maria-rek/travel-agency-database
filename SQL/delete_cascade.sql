USE biuro_podrozy;
GO

/* Usunięcie rezerwacji kaskadowo usuwa jej płatność, transporty i uczestników.
   Skrypt działa w transakcji wycofywanej na końcu, więc dane testowe się nie zmieniają.
*/
BEGIN TRANSACTION;

SELECT * FROM Platnosci WHERE Id_rezerwacji = 1;
SELECT * FROM Rezerwacje_Transporty WHERE Id_rezerwacji = 1;
SELECT * FROM Rezerwacje_Uczestnicy WHERE Id_rezerwacji = 1;

DELETE FROM Rezerwacje WHERE Id_rezerwacji = 1;

SELECT * FROM Platnosci WHERE Id_rezerwacji = 1;
SELECT * FROM Rezerwacje_Transporty WHERE Id_rezerwacji = 1;
SELECT * FROM Rezerwacje_Uczestnicy WHERE Id_rezerwacji = 1;

ROLLBACK TRANSACTION;
