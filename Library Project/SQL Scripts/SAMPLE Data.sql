USE TESTPersonalLibrary;
GO

------------------------------------------------------------
-- 1. Fiction / Non-Fiction
------------------------------------------------------------
INSERT INTO FictionNonFiction (CategoryName)
VALUES ('Fiction'), ('Non-Fiction');

------------------------------------------------------------
-- 2. Genres
------------------------------------------------------------
INSERT INTO Genres (GenreName)
VALUES 
('Fantasy'),
('Science Fiction'),
('Mystery'),
('Biography'),
('Self-Help'),
('History');

------------------------------------------------------------
-- 3. Publishers (10 total)
------------------------------------------------------------
INSERT INTO Publishers (PublisherName)
VALUES
('Tor Books'),              -- 1
('Penguin Random House'),   -- 2
('HarperCollins'),          -- 3
('Orbit'),                  -- 4
('Intra Publishing'),       -- 5
('Del Rey'),                -- 6
('Bantam Books'),           -- 7
('Macmillan'),              -- 8
('Scholastic'),             -- 9
('Simon & Schuster');       -- 10

------------------------------------------------------------
-- 4. Series (8 total)
------------------------------------------------------------
INSERT INTO Series (SeriesName)
VALUES
('Mistborn'),               -- 1
('The Stormlight Archive'), -- 2
('None'),                   -- 3
('Dune Saga'),              -- 4
('Discworld'),              -- 5
('Foundation'),             -- 6
('Percy Jackson'),          -- 7
('The Expanse');            -- 8

------------------------------------------------------------
-- 5. Authors (25 total)
------------------------------------------------------------
INSERT INTO Authors (FirstName, LastName)
VALUES
('Brandon', 'Sanderson'),   -- 1
('Patrick', 'Rothfuss'),    -- 2
('Agatha', 'Christie'),     -- 3
('Walter', 'Isaacson'),     -- 4
('James', 'Clear'),         -- 5
('Neil', 'Gaiman'),         -- 6
('Terry', 'Pratchett'),     -- 7
('Isaac', 'Asimov'),        -- 8
('Arthur', 'Clarke'),       -- 9
('Frank', 'Herbert'),       -- 10
('Ursula', 'Le Guin'),      -- 11
('Robin', 'Hobb'),          -- 12
('Stephen', 'King'),        -- 13
('Neil', 'Stephenson'),     -- 14
('Andy', 'Weir'),           -- 15
('Colleen', 'Hoover'),      -- 16
('Sarah', 'Maas'),          -- 17
('John', 'Grisham'),        -- 18
('Malcolm', 'Gladwell'),    -- 19
('Yuval', 'Harari'),        -- 20
('Michelle', 'Obama'),      -- 21
('Rick', 'Riordan'),        -- 22
('Dan', 'Brown'),           -- 23
('Ernest', 'Hemingway'),    -- 24
('George', 'Orwell');       -- 25

------------------------------------------------------------
-- 6. Books (26 total)
------------------------------------------------------------
INSERT INTO Books 
(Title, PublicationYear, ISBN10, ISBN13, PageCount, FictionNonFictionID, SeriesID, SeriesOrder, GenreID, PublisherID)
VALUES
('Mistborn: The Final Empire', 2006, '076531178X', '9780765311788', 541, 1, 1, 1, 1, 1),
('The Way of Kings', 2010, '0765326353', '9780765326355', 1007, 1, 2, 1, 1, 4),
('Murder on the Orient Express', 1934, '0062693662', '9780062693662', 256, 1, NULL, NULL, 3, 3),
('Steve Jobs', 2011, '1451648537', '9781451648539', 656, 2, NULL, NULL, 4, 2),
('Atomic Habits', 2018, '0735211299', '9780735211292', 320, 2, NULL, NULL, 5, 5),

('Dune', 1965, '0441172717', '9780441172719', 688, 1, 4, 1, 2, 6),
('Dune Messiah', 1969, '0441172695', '9780441172696', 336, 1, 4, 2, 2, 6),
('Good Omens', 1990, '0060853980', '9780060853983', 432, 1, NULL, NULL, 1, 3),
('American Gods', 2001, '0062472100', '9780062472106', 480, 1, NULL, NULL, 1, 2),
('The Hobbit', 1937, '054792822X', '9780547928227', 310, 1, NULL, NULL, 1, 2),

('Leviathan Wakes', 2011, '0316129089', '9780316129084', 592, 1, 8, 1, 2, 7),
('Caliban''s War', 2012, '0316129062', '9780316129060', 624, 1, 8, 2, 2, 7),

('Foundation', 1951, '0553293354', '9780553293357', 296, 1, 6, 1, 2, 8),
('Foundation and Empire', 1952, '0553293370', '9780553293371', 320, 1, 6, 2, 2, 8),

('The Lightning Thief', 2005, '0786838655', '9780786838653', 377, 1, 7, 1, 1, 9),
('The Sea of Monsters', 2006, '1423103343', '9781423103349', 304, 1, 7, 2, 1, 9),

('The Martian', 2011, '0553418025', '9780553418026', 387, 1, NULL, NULL, 2, 10),
('Project Hail Mary', 2021, '0593135202', '9780593135204', 496, 1, NULL, NULL, 2, 10),

('The Shining', 1977, '0307743659', '9780307743657', 688, 1, NULL, NULL, 3, 3),
('It', 1986, '1501142976', '9781501142970', 1138, 1, NULL, NULL, 3, 3),

-- *** UPDATED PUBLISHERS BELOW ***
('Educated', 2018, '0399590501', '9780399590504', 352, 2, NULL, NULL, 4, 2),  -- Penguin
('Becoming', 2018, '1524763136', '9781524763138', 448, 2, NULL, NULL, 4, 3),  -- HarperCollins
('Outliers', 2008, '0316017930', '9780316017930', 336, 2, NULL, NULL, 5, 6),  -- Del Rey
('Sapiens', 2011, '0062316095', '9780062316097', 498, 2, NULL, NULL, 6, 7),   -- Bantam
('1984', 1949, '0451524934', '9780451524935', 328, 1, NULL, NULL, 3, 8),      -- Macmillan

-- NEW BOOK
('The Name of the Wind', 2007, '0756404746', '9780756404741', 662, 1, NULL, NULL, 1, 5);

------------------------------------------------------------
-- 7. BookAuthors
------------------------------------------------------------
INSERT INTO BookAuthors (BookID, AuthorID) VALUES
(1,1),(2,1),(3,3),(4,4),(5,5),
(6,10),(7,10),
(8,6),(9,6),(10,6),
(11,22),(12,22),
(13,8),(14,8),
(15,22),(16,22),
(17,15),(18,15),
(19,13),(20,13),
(21,21),(22,21),
(23,19),(24,20),
(25,25),
(26,2);

------------------------------------------------------------
-- 8. Formats
------------------------------------------------------------
INSERT INTO Formats (FormatName)
VALUES ('Hardcover'), ('Paperback'), ('eBook'), ('Audiobook');

------------------------------------------------------------
-- 9. ReadingStatus
------------------------------------------------------------
INSERT INTO ReadingStatus (StatusName)
VALUES ('Unread'), ('In Progress'), ('Completed');

------------------------------------------------------------
-- 10. BookCopies
------------------------------------------------------------
INSERT INTO BookCopies (BookID, FormatID, ReadingStatusID) VALUES
(1,1,3),(1,2,1),
(2,1,2),
(3,2,3),
(4,3,1),
(5,3,2),

(6,1,1),(6,2,2),(6,3,3),
(7,1,1),(7,3,2),

(8,2,3),(8,3,1),
(9,1,2),(9,4,1),
(10,2,3),(10,3,1),

(11,1,1),(11,3,2),
(12,1,2),(12,3,3),

(13,2,1),(13,3,2),
(14,2,3),(14,3,1),

(15,1,1),(15,2,2),
(16,1,2),(16,2,3),

(17,3,1),(17,4,3),
(18,3,2),(18,4,1),

(19,1,3),(19,2,1),
(20,1,1),(20,2,2),

(21,3,1),
(22,3,2),
(23,3,3),
(24,3,1),
(25,2,3),(25,3,1),

-- NEW BOOK COPIES
(26,1,1),
(26,2,2),
(26,3,3);