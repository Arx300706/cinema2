-- ==========================================
-- 1. INSERTION DES GENRES (3)
-- ==========================================
INSERT INTO genre (id, nom) VALUES (1, 'Action');
INSERT INTO genre (id, nom) VALUES (2, 'Comédie');
INSERT INTO genre (id, nom) VALUES (3, 'Drame');

-- ==========================================
-- 2. INSERTION DES FILMS (10)
-- ==========================================
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (1, 'Fast and Furious', 'Rob Cohen', '2001-06-22');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (2, 'Brice de Nice', 'James Huth', '2005-01-26');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (3, 'Green Book', 'Peter Farrelly', '2018-11-16');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (4, 'John Wick', 'Chad Stahelski', '2014-10-24');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (5, 'Intouchables', 'Olivier Nakache', '2011-11-02');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (6, 'Le Dîner de Cons', 'Francis Veber', '1998-04-15');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (7, 'La Haine', 'Mathieu Kassovitz', '1995-05-31');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (8, 'Kaamelott - Premier Volet', 'Alexandre Astier', '2021-07-21');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (9, 'Gladiator', 'Ridley Scott', '2000-05-05');
INSERT INTO film (id, nom, realisateur, date_sortie) VALUES (10, 'Les Visiteurs', 'Jean-Marie Poiré', '1993-01-27');

-- ==========================================
-- 3. LIAISON FILM_GENRE
-- ==========================================
-- Action
INSERT INTO film_genre (id_genre, id_film) VALUES (1, 1);
INSERT INTO film_genre (id_genre, id_film) VALUES (1, 4);
INSERT INTO film_genre (id_genre, id_film) VALUES (1, 9);
-- Comédie
INSERT INTO film_genre (id_genre, id_film) VALUES (2, 2);
INSERT INTO film_genre (id_genre, id_film) VALUES (2, 5);
INSERT INTO film_genre (id_genre, id_film) VALUES (2, 6);
INSERT INTO film_genre (id_genre, id_film) VALUES (2, 8);
INSERT INTO film_genre (id_genre, id_film) VALUES (2, 10);
-- Drame
INSERT INTO film_genre (id_genre, id_film) VALUES (3, 3);
INSERT INTO film_genre (id_genre, id_film) VALUES (3, 7);

-- ==========================================
-- 4. INSERTION DES SALLES (3)
-- ==========================================
INSERT INTO salle (id, nom) VALUES (1, 'Salle 1');
INSERT INTO salle (id, nom) VALUES (2, 'Salle 2');
INSERT INTO salle (id, nom) VALUES (3, 'Salle 3');

-- ==========================================
-- 5. INSERTION DES PLACES (5 par salle, type A1, A2...)
-- ==========================================
-- Salle 1 (Places 1 à 5)
INSERT INTO place (id, nom, id_salle) VALUES (1, 'A1', 1);
INSERT INTO place (id, nom, id_salle) VALUES (2, 'A2', 1);
INSERT INTO place (id, nom, id_salle) VALUES (3, 'A3', 1);
INSERT INTO place (id, nom, id_salle) VALUES (4, 'A4', 1);
INSERT INTO place (id, nom, id_salle) VALUES (5, 'A5', 1);

-- Salle 2 (Places 6 à 10)
INSERT INTO place (id, nom, id_salle) VALUES (6, 'A1', 2);
INSERT INTO place (id, nom, id_salle) VALUES (7, 'A2', 2);
INSERT INTO place (id, nom, id_salle) VALUES (8, 'A3', 2);
INSERT INTO place (id, nom, id_salle) VALUES (9, 'A4', 2);
INSERT INTO place (id, nom, id_salle) VALUES (10, 'A5', 2);

-- Salle 3 (Places 11 à 15)
INSERT INTO place (id, nom, id_salle) VALUES (11, 'A1', 3);
INSERT INTO place (id, nom, id_salle) VALUES (12, 'A2', 3);
INSERT INTO place (id, nom, id_salle) VALUES (13, 'A3', 3);
INSERT INTO place (id, nom, id_salle) VALUES (14, 'A4', 3);
INSERT INTO place (id, nom, id_salle) VALUES (15, 'A5', 3);

-- ==========================================
-- 6. INSERTION TYPE CLIENT (3)
-- ==========================================
INSERT INTO TypeClient (id, nom) VALUES (1, 'Normal');
INSERT INTO TypeClient (id, nom) VALUES (2, 'Etudiant');
INSERT INTO TypeClient (id, nom) VALUES (3, 'Senior');

-- ==========================================
-- 7. INSERTION HISTORIQUE PRIX (1 par type)
-- ==========================================
-- Normal : 12.00
INSERT INTO hitsoriquePrix (id, prix, dateReport, id_typeClient) VALUES (1, 12.00, '2023-01-01 00:00:00', 1);
-- Etudiant : 8.00
INSERT INTO hitsoriquePrix (id, prix, dateReport, id_typeClient) VALUES (2, 8.00, '2023-01-01 00:00:00', 2);
-- Senior : 9.00
INSERT INTO hitsoriquePrix (id, prix, dateReport, id_typeClient) VALUES (3, 9.00, '2023-01-01 00:00:00', 3);

-- ==========================================
-- 8. INSERTION SEANCES
-- ==========================================
-- Il faut 4 séances pour avoir 20 tickets (car 3 salles * 5 places = 15 places max par séance)

-- Seance 1 : Salle 1 (5 places dispo)
INSERT INTO seance (id, daty, heureDebut, heureFin, id_salle, id_film) 
VALUES (1, '2023-12-01', '18:00:00', '20:00:00', 1, 1);

-- Seance 2 : Salle 2 (5 places dispo)
INSERT INTO seance (id, daty, heureDebut, heureFin, id_salle, id_film) 
VALUES (2, '2023-12-01', '18:00:00', '20:00:00', 2, 2);

-- Seance 3 : Salle 3 (5 places dispo)
INSERT INTO seance (id, daty, heureDebut, heureFin, id_salle, id_film) 
VALUES (3, '2023-12-01', '18:00:00', '20:00:00', 3, 3);

-- Seance 4 : Salle 1 (5 places dispo, autre séance pour atteindre 20 tickets)
INSERT INTO seance (id, daty, heureDebut, heureFin, id_salle, id_film) 
VALUES (4, '2023-12-01', '21:00:00', '23:00:00', 1, 4);


-- ==========================================
-- 9. INSERTION TICKETS (20) + TYPECLIENT_TICKET
-- ==========================================

-- --- SEANCE 1 (Salle 1, Places 1-5) ---
-- Ticket 1 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (1, 12.00, '2023-11-30 10:00:00', 1, 1);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (1, 1, 1, 'Jean Dupont');

-- Ticket 2 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (2, 8.00, '2023-11-30 10:05:00', 2, 1);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (2, 2, 2, 'Paul Martin');

-- Ticket 3 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (3, 9.00, '2023-11-30 10:10:00', 3, 1);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (3, 3, 3, 'Robert Bernard');

-- Ticket 4 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (4, 12.00, '2023-11-30 11:00:00', 4, 1);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (4, 1, 4, 'Michel Petit');

-- Ticket 5 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (5, 8.00, '2023-11-30 11:05:00', 5, 1);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (5, 2, 5, 'Lucas Dubreuil');


-- --- SEANCE 2 (Salle 2, Places 6-10) ---
-- Ticket 6 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (6, 9.00, '2023-11-30 12:00:00', 6, 2);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (6, 3, 6, 'Marie Curie');

-- Ticket 7 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (7, 12.00, '2023-11-30 12:15:00', 7, 2);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (7, 1, 7, 'Pierre Durand');

-- Ticket 8 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (8, 8.00, '2023-11-30 12:30:00', 8, 2);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (8, 2, 8, 'Sophie Lemaire');

-- Ticket 9 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (9, 12.00, '2023-11-30 13:00:00', 9, 2);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (9, 1, 9, 'Jacques Moreau');

-- Ticket 10 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (10, 9.00, '2023-11-30 13:15:00', 10, 2);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (10, 3, 10, 'Isabelle Simon');


-- --- SEANCE 3 (Salle 3, Places 11-15) ---
-- Ticket 11 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (11, 8.00, '2023-11-30 14:00:00', 11, 3);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (11, 2, 11, 'Thomas Michel');

-- Ticket 12 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (12, 12.00, '2023-11-30 14:10:00', 12, 3);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (12, 1, 12, ' Julie Garcia');

-- Ticket 13 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (13, 9.00, '2023-11-30 14:20:00', 13, 3);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (13, 3, 13, 'Bernard Roux');

-- Ticket 14 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (14, 8.00, '2023-11-30 15:00:00', 14, 3);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (14, 2, 14, 'Clement Loyer');

-- Ticket 15 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (15, 12.00, '2023-11-30 15:10:00', 15, 3);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (15, 1, 15, 'Camille Roy');


-- --- SEANCE 4 (Salle 1, Places 1-5 réutilisées pour une autre séance) ---
-- Ticket 16 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (16, 12.00, '2023-11-30 16:00:00', 1, 4);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (16, 1, 16, 'Nicolas Perez');

-- Ticket 17 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (17, 9.00, '2023-11-30 16:15:00', 2, 4);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (17, 3, 17, 'Martine Fernandez');

-- Ticket 18 : Etudiant (8.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (18, 8.00, '2023-11-30 16:30:00', 3, 4);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (18, 2, 18, 'Kevin Lemaitre');

-- Ticket 19 : Normal (12.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (19, 12.00, '2023-11-30 17:00:00', 4, 4);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (19, 1, 19, 'Alexandre Bertrand');

-- Ticket 20 : Senior (9.00)
INSERT INTO ticket (id, prix, dateAchat, id_place, id_seance) 
VALUES (20, 9.00, '2023-11-30 17:15:00', 5, 4);
INSERT INTO TypeClient_ticket (id, id_typeClient, id_ticket, infoClient) 
VALUES (20, 3, 20, 'Chantal Guillet');