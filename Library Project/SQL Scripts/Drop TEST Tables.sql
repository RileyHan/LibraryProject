USE TESTPersonalLibrary;
GO

-- Drop child tables first (those with foreign keys)
IF OBJECT_ID('BookCopies', 'U') IS NOT NULL DROP TABLE BookCopies;
IF OBJECT_ID('BookAuthors', 'U') IS NOT NULL DROP TABLE BookAuthors;

-- Drop core tables
IF OBJECT_ID('Books', 'U') IS NOT NULL DROP TABLE Books;
IF OBJECT_ID('Authors', 'U') IS NOT NULL DROP TABLE Authors;

-- Drop lookup tables
IF OBJECT_ID('Formats', 'U') IS NOT NULL DROP TABLE Formats;
IF OBJECT_ID('ReadingStatus', 'U') IS NOT NULL DROP TABLE ReadingStatus;
IF OBJECT_ID('Genres', 'U') IS NOT NULL DROP TABLE Genres;
IF OBJECT_ID('Publishers', 'U') IS NOT NULL DROP TABLE Publishers;
IF OBJECT_ID('Series', 'U') IS NOT NULL DROP TABLE Series;
IF OBJECT_ID('FictionNonFiction', 'U') IS NOT NULL DROP TABLE FictionNonFiction;