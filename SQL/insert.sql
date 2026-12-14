USE biuro_podrozy;
GO

INSERT INTO Destynacje (Kraj, Region, Miasto) VALUES 
('Polska', 'Małopolska', 'Kraków'),
('Włochy', 'Lacjum', 'Rzym'),
('Francja', NULL, 'Paryż'),
('USA', 'Nevada', 'Las Vegas'),
('USA', 'Nowy Jork', 'Nowy Jork'),
('ZEA', NULL, 'Dubaj'),
('Malediwy', NULL, 'Male'),
('Wielka Brytania', 'Anglia', 'Londyn'),
('Egipt', 'Synaj', 'Sharm El Sheikh'),
('Monako', NULL, 'Monako'),
('Hiszpania', 'Katalonia', 'Barcelona'),
('Japonia', 'Tokio', 'Tokio');

INSERT INTO Hotele (Nazwa, Standard, Adres, Certyfikat_wspolpracy) VALUES 
('Hotel Copernicus', 5, 'Kanonicza 16, Kraków', 'aktywny'),
('Hotel Hassler', 5, 'Piazza Trinita 6, Rzym', 'aktywny'),
('Ritz Paris', 5, 'Place Vendome 15, Paryż', 'aktywny'),
('Bellagio', 5, 'Las Vegas Blvd, Las Vegas', 'aktywny'),
('The Plaza', 5, '5th Avenue, Nowy Jork', 'aktywny'),
('Burj Al Arab', 5, 'Jumeirah St, Dubaj', 'aktywny'), 
('One and Only Reethi Rah', 5, 'North Atoll, Male', 'aktywny'),
('The Savoy', 5, 'Strand, Londyn', 'wygasł'),
('Four Seasons Resort', 5, 'Four Seasons Blvd, Sharm El Sheikh', 'aktywny'),
('Hotel de Paris', 5, 'Place du Casino, Monako', 'aktywny'),
('W Barcelona', 5, 'Placa de la Rosa, Barcelona', 'aktywny');

INSERT INTO Piloci (Imie, Nazwisko, Email, Telefon, Data_zatrudnienia, Status_pilota) VALUES 
('Rafał', 'Ostrowski', 'rafal.ostrowski@example.com', '500100100', '2016-01-01', 'aktywny'),
('Dominik', 'Jaworski', 'dominik.jaworski@example.com', '500100101', '2019-03-15', 'aktywny'),
('Łukasz', 'Wróbel', 'lukasz.wrobel@example.com', '500100102', '2018-05-20', 'aktywny'),
('Kamil', 'Zając', 'kamil.zajac@example.com', '500100103', '2022-07-01', 'niedostępny'),
('Sebastian', 'Król', 'sebastian.krol@example.com', '500100104', '2015-11-10', 'aktywny'),
('Mateusz', 'Wieczorek', 'mateusz.wieczorek@example.com', '500100105', '2021-01-05', 'aktywny'),
('Damian', 'Górski', 'damian.gorski@example.com', '500100106', '2020-09-01', 'zakończona współpraca'),
('Wojciech', 'Stępień', 'wojciech.stepien@example.com', '500100107', '2020-06-15', 'aktywny'),
('Artur', 'Sadowski', 'artur.sadowski@example.com', '500100108', '2019-02-28', 'aktywny'),
('Jacek', 'Pietrzak', 'jacek.pietrzak@example.com', '500100109', '2016-04-10', 'aktywny');

INSERT INTO Transporty (Numer_transportu, Typ_transportu, Przewoznik, Miejsce_poczatkowe, Miejsce_docelowe, Data_wyjazdu, Data_przyjazdu) VALUES 
('LOT001', 'samolot', 'LOT', 'Warszawa', 'Kraków', '2025-06-01 08:00', '2025-06-01 09:00'),
('LOT002', 'samolot', 'LOT', 'Kraków', 'Warszawa', '2025-06-08 14:00', '2025-06-08 15:00'),
('AF1234', 'samolot', 'AirFrance', 'Warszawa', 'Paryż', '2025-06-15 10:00', '2025-06-15 12:30'),
('DL9999', 'samolot', 'Delta', 'Warszawa', 'Nowy Jork', '2025-08-01 07:00', '2025-08-01 17:00'),
('EK1010', 'samolot', 'Emirates', 'Warszawa', 'Dubaj', '2025-07-01 05:00', '2025-07-01 13:00'),
('RYAN01', 'samolot', 'Ryanair', 'Modlin', 'Rzym', '2025-07-15 14:00', '2025-07-15 16:00'),
('WIZZ01', 'samolot', 'WizzAir', 'Katowice', 'Londyn', '2025-09-01 11:00', '2025-09-01 13:00'),
('PKP500', 'pociąg', 'PKP', 'Gdańsk', 'Kraków', '2025-06-20 12:00', '2025-06-20 18:00'),
('BUS666', 'autokar', 'Sindbad', 'Wrocław', 'Paryż', '2025-08-15 20:00', '2025-08-16 12:00'),
('LH1111', 'samolot', 'Lufthansa', 'Warszawa', 'Las Vegas', '2025-07-10 09:00', '2025-07-10 20:00'),
('QATAR1', 'samolot', 'Qatar', 'Warszawa', 'Male', '2025-05-05 06:00', '2025-05-06 10:00'),
('EGYPT1', 'samolot', 'EnterAir', 'Poznań', 'Sharm El Sheikh', '2025-08-05 07:00', '2025-08-05 11:00'),
('PRIVMJ', 'samolot', 'PrivateJet', 'Chicago', 'Monako', '2025-08-16 14:00', '2025-08-16 22:00'),
('EIP555', 'pociąg', 'PKP', 'Warszawa', 'Gdańsk', '2025-06-01 05:00', '2025-06-01 08:00'),
('BA007', 'samolot', 'British Airways', 'Londyn', 'Las Vegas', '2025-09-10 06:00', '2025-09-10 18:00'),
('AF1235', 'samolot', 'AirFrance', 'Paryż', 'Warszawa', '2025-09-20 08:00', '2025-09-20 10:30'),
('DL9998', 'samolot', 'Delta', 'Nowy Jork', 'Warszawa', '2025-10-01 11:00', '2025-10-02 08:00'),
('EK1011', 'samolot', 'Emirates', 'Dubaj', 'Warszawa', '2025-08-20 05:00', '2025-08-20 13:00'),
('RYAN02', 'samolot', 'Ryanair', 'Rzym', 'Modlin', '2025-08-05 14:00', '2025-08-05 16:00'),
('LH1112', 'samolot', 'Lufthansa', 'Las Vegas', 'Warszawa', '2025-09-05 09:00', '2025-09-06 08:00'),
('BUS667', 'autokar', 'Sindbad', 'Paryż', 'Wrocław', '2025-07-25 18:00', '2025-07-26 10:00');

INSERT INTO Dane_Osobowe (Imie, Nazwisko, Email, Nr_telefonu, Data_urodzenia) VALUES 
('Anna', 'Kowalska', 'anna.kowalska@example.com', '600100100', '2001-04-12'),
('Piotr', 'Wiśniewski', 'piotr.wisniewski@example.com', '600100101', '1964-03-08'),
('Katarzyna', 'Wójcik', 'katarzyna.wojcik@example.com', '600100102', '1983-11-19'),
('Tomasz', 'Kamiński', 'tomasz.kaminski@example.com', '600100103', '1978-05-02'),
('Magdalena', 'Kamińska', 'magdalena.kaminska@example.com', '600100104', '1981-09-14'),
('Marek', 'Zieliński', 'marek.zielinski@example.com', '600100105', '1972-01-25'),
('Agnieszka', 'Szymańska', 'agnieszka.szymanska@example.com', '600100106', '1990-03-03'),
('Paweł', 'Woźniak', 'pawel.wozniak@example.com', '600100107', '1987-10-07'),
('Ewa', 'Dąbrowska', 'ewa.dabrowska@example.com', '600100108', '1986-07-16'),
('Julia', 'Kozłowska', 'julia.kozlowska@example.com', '600100109', '2002-08-29'),
('Michał', 'Jankowski', 'michal.jankowski@example.com', '600100110', '1985-04-11'),
('Natalia', 'Mazur', 'natalia.mazur@example.com', '600100111', '1995-12-02'),
('Krzysztof', 'Wojciechowski', 'krzysztof.wojciechowski@example.com', '600100112', '1991-06-18'),
('Karolina', 'Kwiatkowska', 'karolina.kwiatkowska@example.com', '600100113', '1980-02-27'),
('Adam', 'Kwiatkowski', 'adam.kwiatkowski@example.com', '600100114', '1970-11-30'),
('Zuzanna', 'Piotrowska', 'zuzanna.piotrowska@example.com', '600100115', '2001-10-05'),
('Aleksandra', 'Grabowska', 'aleksandra.grabowska@example.com', '600100116', '1993-01-21'),
('Monika', 'Pawłowska', 'monika.pawlowska@example.com', '600100117', '1992-09-09'),
('Weronika', 'Michalska', 'weronika.michalska@example.com', '600100118', '1999-03-24'),
('Joanna', 'Nowicka', 'joanna.nowicka@example.com', '600100119', '1995-06-13'),
('Zofia', 'Kamińska', NULL, NULL, '2013-04-22'),
('Jan', 'Kamiński', NULL, NULL, '2015-10-17'),
('Lena', 'Wojciechowska', NULL, NULL, '2018-05-09'),
('Maja', 'Kwiatkowska', NULL, NULL, '2012-03-15'),
('Bartłomiej', 'Adamczyk', 'bartlomiej.adamczyk@example.com', '600100124', '1986-02-20'), 
('Andrzej', 'Sikora', 'andrzej.sikora@example.com', '600100125', '1965-08-14'), 
('Oliwia', 'Baran', 'oliwia.baran@example.com', '600100126', '1997-02-11'); 

INSERT INTO Wycieczki (Kod_wycieczki, Nazwa, Opis, Status_wycieczki, Id_destynacji) VALUES 
('PLKRK001', 'Kraków Standard', 'Zwiedzanie Wawelu, Rynku i Sukiennic z przewodnikiem', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Polska' AND Region='Małopolska' AND Miasto='Kraków')),
('ITROM002', 'Rzymskie Wakacje', 'Koloseum, Watykan i Forum Romanum autokarem', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Włochy' AND Region='Lacjum' AND Miasto='Rzym')),
('FRPAR003', 'Paryż w Pigułce', 'Wjazd na Wieżę Eiffla, Luwr i rejs po Sekwanie', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Francja' AND Region IS NULL AND Miasto='Paryż')),
('USALV004', 'Las Vegas Trip', 'Spacer główną ulicą, pokaz fontann i czas wolny', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='USA' AND Region='Nevada' AND Miasto='Las Vegas')),
('USANY005', 'Nowy Jork City', 'Statua Wolności, Times Square i spacer po parku', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='USA' AND Region='Nowy Jork' AND Miasto='Nowy Jork')),
('DXB006', 'Dubaj Express', 'Wjazd na Burj Khalifa, Dubai Mall i plażowanie', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='ZEA' AND Region IS NULL AND Miasto='Dubaj')),
('MLE007', 'Malediwy Wypoczynek', 'Typowe plażowanie, hotel i basen przez tydzień', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Malediwy' AND Region IS NULL AND Miasto='Male')),
('UKLON008', 'Londyn Klasyczny', 'Big Ben, London Eye i zmiana warty pod pałacem', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Wielka Brytania' AND Region='Anglia' AND Miasto='Londyn')),
('EGSAR009', 'Egipt All Inclusive', 'Siedzenie nad basenem, bufet i wycieczka na quady', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Egipt' AND Region='Synaj' AND Miasto='Sharm El Sheikh')),
('MON010', 'Monako Spacer', 'Spacer pod kasyno, oceanarium i zdjęcia w porcie', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Monako' AND Region IS NULL AND Miasto='Monako')),
('PLKRK001VIP', 'Kraków i Wieliczka', 'Zwiedzanie miasta plus kopalnia soli', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Polska' AND Region='Małopolska' AND Miasto='Kraków')),
('ITROM002REL', 'Rzym i Watykan', 'Całodzienne zwiedzanie bazyliki i muzeów', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Włochy' AND Region='Lacjum' AND Miasto='Rzym')),
('FRPAR003ART', 'Paryż Muzealny', 'Luwr, dOrsay i dzielnica łacińska pieszo', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Francja' AND Region IS NULL AND Miasto='Paryż')),
('USALV004VIP', 'Vegas i Kanion', 'Wycieczka autokarowa nad Wielki Kanion', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='USA' AND Region='Nevada' AND Miasto='Las Vegas')),
('USANY005BUS', 'NY Objazdówka', 'Zwiedzanie Manhattanu piętrowym autobusem', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='USA' AND Region='Nowy Jork' AND Miasto='Nowy Jork')),
('DXB006GOLD', 'Dubaj i Pustynia', 'Safari samochodami terenowymi po wydmach', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='ZEA' AND Region IS NULL AND Miasto='Dubaj')),
('MLE007HON', 'Malediwy Nurkowanie', 'Snorkeling na rafie koralowej przy hotelu', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Malediwy' AND Region IS NULL AND Miasto='Male')),
('UKLON008ROY', 'Londyn Historyczny', 'Tower of London i spacer wzdłuż Tamizy', 'planowana',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Wielka Brytania' AND Region='Anglia' AND Miasto='Londyn')),
('EGSAR009FAM', 'Egipt Piramidy', 'Całodniowa wycieczka autokarem pod piramidy', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Egipt' AND Region='Synaj' AND Miasto='Sharm El Sheikh')),
('MON010YCH', 'Lazurowe Wybrzeże', 'Wycieczka pociągiem do Nicei i Cannes', 'aktywna',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Monako' AND Region IS NULL AND Miasto='Monako')),
('ESBAR011', 'Barcelona Sun', 'Wycieczka widmo bez terminow', 'planowana',
 (SELECT Id_destynacji FROM Destynacje WHERE Kraj='Hiszpania' AND Region='Katalonia' AND Miasto='Barcelona'));

INSERT INTO Zakwaterowanie (Kod_wycieczki, Id_hotelu, Czas_trwania, Cena_za_osobe) VALUES 
('PLKRK001', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Copernicus' AND Adres='Kanonicza 16, Kraków'), 3, 1500.00),
('ITROM002', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Hassler' AND Adres='Piazza Trinita 6, Rzym'), 5, 3000.00),
('FRPAR003', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Ritz Paris' AND Adres='Place Vendome 15, Paryż'), 4, 10000.00),
('USALV004', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Bellagio' AND Adres='Las Vegas Blvd, Las Vegas'), 7, 8000.00),
('USANY005', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Plaza' AND Adres='5th Avenue, Nowy Jork'), 5, 9500.00),
('DXB006', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Burj Al Arab' AND Adres='Jumeirah St, Dubaj'), 7, 15000.00),
('MLE007', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='One and Only Reethi Rah' AND Adres='North Atoll, Male'), 10, 12000.00),
('UKLON008', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Savoy' AND Adres='Strand, Londyn'), 4, 4000.00),
('EGSAR009', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Four Seasons Resort' AND Adres='Four Seasons Blvd, Sharm El Sheikh'), 14, 2500.00),
('MON010', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel de Paris' AND Adres='Place du Casino, Monako'), 3, 20000.00),
('PLKRK001VIP', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Copernicus' AND Adres='Kanonicza 16, Kraków'), 3, 3000.00),
('ITROM002REL', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Hassler' AND Adres='Piazza Trinita 6, Rzym'), 7, 4000.00),
('FRPAR003ART', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Ritz Paris' AND Adres='Place Vendome 15, Paryż'), 5, 11000.00),
('USALV004VIP', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Bellagio' AND Adres='Las Vegas Blvd, Las Vegas'), 7, 25000.00),
('USANY005BUS', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Plaza' AND Adres='5th Avenue, Nowy Jork'), 3, 12000.00),
('DXB006GOLD', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Burj Al Arab' AND Adres='Jumeirah St, Dubaj'), 14, 30000.00),
('MLE007HON', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='One and Only Reethi Rah' AND Adres='North Atoll, Male'), 14, 18000.00),
('UKLON008ROY', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Savoy' AND Adres='Strand, Londyn'), 5, 6000.00),
('EGSAR009FAM', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Four Seasons Resort' AND Adres='Four Seasons Blvd, Sharm El Sheikh'), 7, 3000.00),
('MON010YCH', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel de Paris' AND Adres='Place du Casino, Monako'), 7, 50000.00);

INSERT INTO Terminy (Data_wyjazdu, Data_powrotu, Status_terminu, Liczba_dostepnych_miejsc, Id_pilota, Kod_wycieczki, Id_hotelu) VALUES 
('2025-06-01', '2025-06-04', 'planowany', 40,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100100'),
 'PLKRK001', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Copernicus' AND Adres='Kanonicza 16, Kraków')),

('2025-07-15', '2025-07-20', 'planowany', 30,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100101'),
 'ITROM002', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Hassler' AND Adres='Piazza Trinita 6, Rzym')),

('2025-06-15', '2025-06-19', 'planowany', 20,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100104'),
 'FRPAR003', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Ritz Paris' AND Adres='Place Vendome 15, Paryż')),

('2025-07-10', '2025-07-17', 'planowany', 100,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100108'),
 'USALV004', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Bellagio' AND Adres='Las Vegas Blvd, Las Vegas')),

('2025-08-01', '2025-08-06', 'planowany', 25,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100102'),
 'USANY005', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Plaza' AND Adres='5th Avenue, Nowy Jork')),

('2025-07-01', '2025-07-08', 'planowany', 10,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100105'),
 'DXB006', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Burj Al Arab' AND Adres='Jumeirah St, Dubaj')),

('2025-05-05', '2025-05-15', 'planowany', 15,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100107'),
 'MLE007', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='One and Only Reethi Rah' AND Adres='North Atoll, Male')),

('2025-09-01', '2025-09-05', 'planowany', 35,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100109'),
 'UKLON008', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Savoy' AND Adres='Strand, Londyn')),

('2025-08-05', '2025-08-19', 'planowany', 50,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100101'),
 'EGSAR009', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Four Seasons Resort' AND Adres='Four Seasons Blvd, Sharm El Sheikh')),

('2025-08-16', '2025-08-19', 'planowany', 5,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100109'),
 'MON010', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel de Paris' AND Adres='Place du Casino, Monako')),

('2025-09-10', '2025-09-17', 'planowany', 20,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100108'),
 'USALV004VIP', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Bellagio' AND Adres='Las Vegas Blvd, Las Vegas')),

('2025-06-20', '2025-06-27', 'planowany', 45,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100100'),
 'ITROM002REL', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Hassler' AND Adres='Piazza Trinita 6, Rzym')),

('2025-10-01', '2025-10-15', 'planowany', 35,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100105'),
 'DXB006GOLD', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Burj Al Arab' AND Adres='Jumeirah St, Dubaj')),

('2025-08-20', '2025-09-03', 'planowany', 50,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100104'),
 'FRPAR003ART', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Ritz Paris' AND Adres='Place Vendome 15, Paryż')),

('2025-08-05', '2025-08-12', 'planowany', 48,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100107'),
 'MLE007HON', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='One and Only Reethi Rah' AND Adres='North Atoll, Male')),

('2025-09-05', '2025-09-10', 'planowany', 30,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100109'),
 'UKLON008ROY', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Savoy' AND Adres='Strand, Londyn')),

('2025-07-25', '2025-08-01', 'planowany', 30,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100101'),
 'EGSAR009FAM', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Four Seasons Resort' AND Adres='Four Seasons Blvd, Sharm El Sheikh')),

('2025-06-10', '2025-06-13', 'planowany', 40,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100100'),
 'PLKRK001VIP', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Copernicus' AND Adres='Kanonicza 16, Kraków')),

('2025-09-15', '2025-09-18', 'planowany', 25,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100102'),
 'USANY005BUS', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='The Plaza' AND Adres='5th Avenue, Nowy Jork')),

('2025-08-16', '2025-08-23', 'planowany', 5,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100109'),
 'MON010YCH', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel de Paris' AND Adres='Place du Casino, Monako')),

('2025-09-01', '2025-09-04', 'planowany', 10,
 (SELECT TOP 1 Id_pilota FROM Piloci WHERE Telefon='500100101'),
 'PLKRK001', (SELECT TOP 1 Id_hotelu FROM Hotele WHERE Nazwa='Hotel Copernicus' AND Adres='Kanonicza 16, Kraków'));

INSERT INTO Klienci (Id_osoby, Login) VALUES 
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='anna.kowalska@example.com'), 'anna_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='piotr.wisniewski@example.com'), 'piotr_w'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='katarzyna.wojcik@example.com'), 'katarzyna_w'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='tomasz.kaminski@example.com'), 'tomasz_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='magdalena.kaminska@example.com'), 'magda_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='marek.zielinski@example.com'), 'marek_z'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='agnieszka.szymanska@example.com'), 'aga_s'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='pawel.wozniak@example.com'), 'pawel_w'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='ewa.dabrowska@example.com'), 'ewa_d'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='julia.kozlowska@example.com'), 'julia_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='michal.jankowski@example.com'), 'michal_j'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='natalia.mazur@example.com'), 'natalia_m'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='krzysztof.wojciechowski@example.com'), 'krzysztof_w'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='karolina.kwiatkowska@example.com'), 'karolina_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='adam.kwiatkowski@example.com'), 'adam_k'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='zuzanna.piotrowska@example.com'), 'zuza_p'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='aleksandra.grabowska@example.com'), 'ola_g'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='monika.pawlowska@example.com'), 'monika_p'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='weronika.michalska@example.com'), 'weronika_m'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='joanna.nowicka@example.com'), 'joanna_n'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='andrzej.sikora@example.com'), 'andrzej_s');

INSERT INTO Uczestnicy (Id_osoby, Typ_dokumentu) VALUES 
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='anna.kowalska@example.com'), 'dowód osobisty'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='piotr.wisniewski@example.com'), 'dowód osobisty'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='katarzyna.wojcik@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='tomasz.kaminski@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='magdalena.kaminska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='marek.zielinski@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='agnieszka.szymanska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='pawel.wozniak@example.com'), 'dowód osobisty'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='ewa.dabrowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='julia.kozlowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='michal.jankowski@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='natalia.mazur@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='krzysztof.wojciechowski@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='karolina.kwiatkowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='adam.kwiatkowski@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='zuzanna.piotrowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='aleksandra.grabowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='monika.pawlowska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='weronika.michalska@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='joanna.nowicka@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='andrzej.sikora@example.com'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Zofia' AND Nazwisko='Kamińska' AND Data_urodzenia='2013-04-22'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Jan' AND Nazwisko='Kamiński' AND Data_urodzenia='2015-10-17'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Lena' AND Nazwisko='Wojciechowska' AND Data_urodzenia='2018-05-09'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Maja' AND Nazwisko='Kwiatkowska' AND Data_urodzenia='2012-03-15'), 'paszport'),
((SELECT Id_osoby FROM Dane_Osobowe WHERE Email='oliwia.baran@example.com'), 'paszport');

USE biuro_podrozy;
GO

DECLARE @Id_rezerwacji INT;

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'zrealizowana', 1500.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='PLKRK001' AND Data_wyjazdu='2025-06-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='anna.kowalska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (1500.00, 'gotówka', 'opłacona', '2025-05-01', '2025-04-28', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'LOT001'),
       (@Id_rezerwacji, 'LOT002');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='anna.kowalska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 3000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='ITROM002' AND Data_wyjazdu='2025-07-15'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='piotr.wisniewski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (3000.00, 'przelew', 'opłacona', '2025-04-20', '2025-04-20', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'RYAN01'),
       (@Id_rezerwacji, 'RYAN02');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='piotr.wisniewski@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 10000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='FRPAR003' AND Data_wyjazdu='2025-06-15'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='katarzyna.wojcik@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (10000.00, 'karta', 'opłacona', '2025-06-01', '2025-06-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'AF1234'),
       (@Id_rezerwacji, 'AF1235');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='katarzyna.wojcik@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'oczekująca', 25000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='USALV004VIP' AND Data_wyjazdu='2025-09-10'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='tomasz.kaminski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (25000.00, NULL, 'nieopłacona', '2025-08-20', NULL, @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'LH1111'),
       (@Id_rezerwacji, 'LH1112');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='tomasz.kaminski@example.com'))),
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Zofia' AND Nazwisko='Kamińska' AND Data_urodzenia='2013-04-22'))),
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Jan' AND Nazwisko='Kamiński' AND Data_urodzenia='2015-10-17')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'zrealizowana', 11000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='FRPAR003ART' AND Data_wyjazdu='2025-08-20'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='magdalena.kaminska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (11000.00, 'karta', 'opłacona', '2025-07-01', '2025-06-30', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'BUS666');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='magdalena.kaminska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 30000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='DXB006GOLD' AND Data_wyjazdu='2025-10-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='marek.zielinski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (30000.00, 'karta', 'opłacona', '2025-09-01', '2025-09-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'EK1010'),
       (@Id_rezerwacji, 'EK1011');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='marek.zielinski@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 12000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MLE007' AND Data_wyjazdu='2025-05-05'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='agnieszka.szymanska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (12000.00, 'przelew', 'opłacona', '2025-04-01', '2025-04-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'QATAR1');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='agnieszka.szymanska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 4000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='ITROM002REL' AND Data_wyjazdu='2025-06-20'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='pawel.wozniak@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (4000.00, 'przelew', 'opłacona', '2025-06-10', '2025-06-10', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'RYAN01');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='pawel.wozniak@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'anulowana', 9500.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='USANY005' AND Data_wyjazdu='2025-08-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='ewa.dabrowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (9500.00, NULL, 'nieopłacona', '2025-07-01', NULL, @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'DL9999'),
       (@Id_rezerwacji, 'DL9998');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='ewa.dabrowska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 20000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MON010' AND Data_wyjazdu='2025-08-16'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='julia.kozlowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (20000.00, 'gotówka', 'opłacona', '2025-08-01', '2025-08-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'PRIVMJ');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='julia.kozlowska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'oczekująca', 20000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MON010' AND Data_wyjazdu='2025-08-16'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='michal.jankowski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (20000.00, NULL, 'nieopłacona', '2025-08-01', NULL, @Id_rezerwacji);

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 4000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='UKLON008' AND Data_wyjazdu='2025-09-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='natalia.mazur@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (4000.00, 'karta', 'opłacona', '2025-08-20', '2025-08-20', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'WIZZ01');

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'zrealizowana', 3000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='EGSAR009FAM' AND Data_wyjazdu='2025-07-25'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='krzysztof.wojciechowski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (3000.00, 'gotówka', 'opłacona', '2025-07-05', '2025-07-05', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'EGYPT1');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='krzysztof.wojciechowski@example.com'))),
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Lena' AND Nazwisko='Wojciechowska' AND Data_urodzenia='2018-05-09')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 50001.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MON010YCH' AND Data_wyjazdu='2025-08-16'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='karolina.kwiatkowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (50001.00, 'przelew', 'opłacona', '2025-08-01', '2025-08-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'PRIVMJ');
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='karolina.kwiatkowska@example.com'))),
(@Id_rezerwacji, (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Imie='Maja' AND Nazwisko='Kwiatkowska' AND Data_urodzenia='2012-03-15')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 50000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MON010YCH' AND Data_wyjazdu='2025-08-16'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='adam.kwiatkowski@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (50000.00, 'przelew', 'opłacona', '2025-08-01', '2025-08-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Transporty (Id_rezerwacji, Numer_transportu)
VALUES (@Id_rezerwacji, 'PRIVMJ');

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'zrealizowana', 15000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='DXB006' AND Data_wyjazdu='2025-07-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='zuzanna.piotrowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (15000.00, 'karta', 'opłacona', '2025-06-15', '2025-06-15', @Id_rezerwacji);
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='zuzanna.piotrowska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'potwierdzona', 15000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='DXB006' AND Data_wyjazdu='2025-07-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='aleksandra.grabowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (15000.00, 'karta', 'opłacona', '2025-06-15', '2025-06-15', @Id_rezerwacji);
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='aleksandra.grabowska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'oczekująca', 18000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='MLE007HON' AND Data_wyjazdu='2025-08-05'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='monika.pawlowska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (18000.00, NULL, 'nieopłacona', '2025-07-10', NULL, @Id_rezerwacji);
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='monika.pawlowska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'zrealizowana', 8000.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='USALV004' AND Data_wyjazdu='2025-07-10'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='weronika.michalska@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (8000.00, 'gotówka', 'opłacona', '2025-07-01', '2025-07-01', @Id_rezerwacji);
INSERT INTO Rezerwacje_Uczestnicy (Id_rezerwacji, Id_osoby)
VALUES (@Id_rezerwacji,
        (SELECT Id_osoby FROM Uczestnicy WHERE Id_osoby=(SELECT Id_osoby FROM Dane_Osobowe WHERE Email='weronika.michalska@example.com')));

INSERT INTO Rezerwacje (Status_rezerwacji, Cena_calkowita, Id_terminu, Id_osoby)
VALUES (
 'anulowana', 1500.00,
 (SELECT TOP 1 Id_terminu FROM Terminy WHERE Kod_wycieczki='PLKRK001' AND Data_wyjazdu='2025-09-01'),
 (SELECT Id_osoby FROM Dane_Osobowe WHERE Email='joanna.nowicka@example.com')
);
SET @Id_rezerwacji = SCOPE_IDENTITY();
INSERT INTO Platnosci (Kwota, Metoda_platnosci, Status_platnosci, Data_planowana, Data_wplaty, Id_rezerwacji)
VALUES (1500.00, NULL, 'nieopłacona', '2025-08-20', NULL, @Id_rezerwacji);
