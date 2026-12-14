USE biuro_podrozy;
GO

/* Zmiana numeru transportu kaskadowo aktualizuje powiązania w Rezerwacje_Transporty.
   Skrypt działa w transakcji wycofywanej na końcu, więc dane testowe się nie zmieniają.
*/
BEGIN TRANSACTION;

SELECT * FROM Transporty WHERE Numer_transportu = 'BUS101';
SELECT * FROM Rezerwacje_Transporty WHERE Numer_transportu = 'BUS101';

UPDATE Transporty
SET Numer_transportu = 'BUS101A'
WHERE Numer_transportu = 'BUS101';

SELECT * FROM Transporty WHERE Numer_transportu = 'BUS101A';
SELECT * FROM Rezerwacje_Transporty WHERE Numer_transportu = 'BUS101A';

ROLLBACK TRANSACTION;
