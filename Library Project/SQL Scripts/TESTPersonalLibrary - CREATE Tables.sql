USE TESTPersonalLibrary;
GO

------------------------------------------------------------
-- 1. Lookup Tables (no dependencies)
------------------------------------------------------------

CREATE TABLE FictionNonFiction (
    FictionNonFictionID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName        VARCHAR(50) NOT NULL
);

CREATE TABLE Series (
    SeriesID    INT IDENTITY(1,1) PRIMARY KEY,
    SeriesName  VARCHAR(255) NOT NULL
);

CREATE TABLE Genres (
    GenreID     INT IDENTITY(1,1) PRIMARY KEY,
    GenreName   VARCHAR(100) NOT NULL
);

CREATE TABLE Publishers (
    PublisherID     INT IDENTITY(1,1) PRIMARY KEY,
    PublisherName   VARCHAR(255) NOT NULL
);

CREATE TABLE Formats (
    FormatID     INT IDENTITY(1,1) PRIMARY KEY,
    FormatName   VARCHAR(50) NOT NULL
);

CREATE TABLE ReadingStatus (
    ReadingStatusID INT IDENTITY(1,1) PRIMARY KEY,
    StatusName      VARCHAR(50) NOT NULL
);

------------------------------------------------------------
-- 2. Core Tables
------------------------------------------------------------

CREATE TABLE Books (
    BookID               INT IDENTITY(1,1) PRIMARY KEY,
    Title                VARCHAR(255) NOT NULL,
    PublicationYear      SMALLINT NULL,
    ISBN10               VARCHAR(10) NULL,
    ISBN13               VARCHAR(13) NULL,
    PageCount            INT NULL,

    -- NEW FIELDS FOR GOOGLE BOOKS API
    CoverImageURL        VARCHAR(500) NULL,
    Description          VARCHAR(MAX) NULL,

    FictionNonFictionID  INT NOT NULL,
    SeriesID             INT NULL,
    SeriesOrder          INT NULL,
    GenreID              INT NOT NULL,
    PublisherID          INT NULL,

    CONSTRAINT FK_Books_FictionNonFiction
        FOREIGN KEY (FictionNonFictionID)
        REFERENCES FictionNonFiction(FictionNonFictionID),

    CONSTRAINT FK_Books_Series
        FOREIGN KEY (SeriesID)
        REFERENCES Series(SeriesID),

    CONSTRAINT FK_Books_Genres
        FOREIGN KEY (GenreID)
        REFERENCES Genres(GenreID),

    CONSTRAINT FK_Books_Publishers
        FOREIGN KEY (PublisherID)
        REFERENCES Publishers(PublisherID)
);

------------------------------------------------------------
-- 3. Authors + Junction Table
------------------------------------------------------------

CREATE TABLE Authors (
    AuthorID    INT IDENTITY(1,1) PRIMARY KEY,
    FirstName   VARCHAR(100),
    LastName    VARCHAR(100)
);

CREATE TABLE BookAuthors (
    BookID     INT NOT NULL,
    AuthorID   INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),

    CONSTRAINT FK_BookAuthors_Books
        FOREIGN KEY (BookID)
        REFERENCES Books(BookID),

    CONSTRAINT FK_BookAuthors_Authors
        FOREIGN KEY (AuthorID)
        REFERENCES Authors(AuthorID)
);

------------------------------------------------------------
-- 4. BookCopies (Format + ReadingStatus moved here)
------------------------------------------------------------

CREATE TABLE BookCopies (
    CopyID           INT IDENTITY(1,1) PRIMARY KEY,
    BookID           INT NOT NULL,
    FormatID         INT NOT NULL,
    ReadingStatusID  INT NULL,

    CONSTRAINT FK_BookCopies_Books
        FOREIGN KEY (BookID)
        REFERENCES Books(BookID),

    CONSTRAINT FK_BookCopies_Formats
        FOREIGN KEY (FormatID)
        REFERENCES Formats(FormatID),

    CONSTRAINT FK_BookCopies_ReadingStatus
        FOREIGN KEY (ReadingStatusID)
        REFERENCES ReadingStatus(ReadingStatusID)
);