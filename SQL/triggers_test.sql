USE biuro_podrozy;
GO

/* Sprawdzenie reguł z triggerów: każda operacja poniżej łamie jedną regułę,
   więc trigger ją odrzuca, a skrypt wypisuje komunikat błędu.
   Dane testowe po uruchomieniu skryptu pozostają bez zmian.
*/


-- 1. Pilot nie może prowadzić dwóch terminów w tym samym czasie
--    (Rafał Ostrowski prowadzi już termin 07-10.05.2027 do Krakowa)
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO Terminy (Data_wyjazdu, Data_powrotu, Status_terminu, Liczba_dostepnych_miejsc, Id_pilota, Kod_wycieczki, Id_hotelu)
    VALUES ('2027-05-08', '2027-05-11', 'planowany', 20,
            (SELECT Id_pilota FROM Piloci WHERE Telefon = '500100100'),
            'PLKRK001',
            (SELECT Id_hotelu FROM Hotele WHERE Nazwa = 'Hotel Copernicus'));

    COMMIT TRANSACTION;
    PRINT N'1. Termin został dodany (reguła NIE zadziałała).';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'1. Odrzucono: ' + ERROR_MESSAGE();
END CATCH;
GO


-- 2. Długość terminu musi zgadzać się z czasem trwania wycieczki (Kraków w Hotelu Rynek trwa 3 dni)
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE Terminy
    SET Data_powrotu = '2027-05-12'
    WHERE Kod_wycieczki = 'PLKRK001' AND Data_wyjazdu = '2027-05-07';

    COMMIT TRANSACTION;
    PRINT N'2. Termin został zmieniony (reguła NIE zadziałała).';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'2. Odrzucono: ' + ERROR_MESSAGE();
END CATCH;
GO


-- 3. Pula miejsc nie może spaść poniżej liczby zapisanych uczestników
--    (na termin 07-10.05.2027 do Krakowa są zapisane 4 osoby)
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE Terminy
    SET Liczba_dostepnych_miejsc = 2
    WHERE Kod_wycieczki = 'PLKRK001' AND Data_wyjazdu = '2027-05-07';

    COMMIT TRANSACTION;
    PRINT N'3. Pula miejsc została zmniejszona (reguła NIE zadziałała).';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'3. Odrzucono: ' + ERROR_MESSAGE();
END CATCH;
GO


-- 4. Nie można zapisać więcej uczestników, niż jest wolnych miejsc
--    (termin do Dubaju 15.04.2027: pula 10 miejsc, zajęte 3, próba dopisania 8 osób)
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @Id_rezerwacji INT;

    INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Data_rezerwacji, Id_terminu, Id_osoby)
    VALUES ('oczekująca', 120000.00, CAST(GETDATE() AS DATE),
            (SELECT Id_terminu FROM Terminy WHERE Kod_wycieczki = 'DXB006' AND Data_wyjazdu = '2027-04-15'),
            (SELECT Id_osoby FROM Klienci WHERE Login = 'andrzej_s'));
    SET @Id_rezerwacji = SCOPE_IDENTITY();

    INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
    SELECT TOP (8) @Id_rezerwacji, Id_osoby
    FROM Uczestnicy
    ORDER BY Id_osoby;

    COMMIT TRANSACTION;
    PRINT N'4. Uczestnicy zostali zapisani (reguła NIE zadziałała).';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT N'4. Odrzucono: ' + ERROR_MESSAGE();
END CATCH;
GO
