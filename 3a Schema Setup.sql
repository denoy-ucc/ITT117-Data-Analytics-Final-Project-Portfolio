-- Turn on Foreign Key checking at the top of the session
PRAGMA foreign_keys = ON;

-- NOTE: A temporary staging table (staging_games) was created first to load
-- the initial cleaned CSV (16,715 rows) before creating and populating the
-- normalized relational tables (platforms, publishers, and games).

-- 1. Create Parent Lookup Table 1: platforms
CREATE TABLE platforms (
    Platform TEXT PRIMARY KEY,
    Media_Format TEXT NOT NULL,
    Console_Generation TEXT NOT NULL
);

INSERT INTO platforms (Platform, Media_Format, Console_Generation)
SELECT DISTINCT Platform, Media_Format, Console_Generation
FROM staging_games;

-- 2. Create Parent Lookup Table 2: publishers
CREATE TABLE publishers (
    Publisher TEXT PRIMARY KEY
);

INSERT INTO publishers (Publisher)
SELECT DISTINCT Publisher
FROM staging_games
WHERE Publisher IS NOT NULL AND Publisher != '';

-- 3. Create Child Table: games (Score_Discrepancy dropped)
CREATE TABLE games (
    Game_ID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Platform TEXT NOT NULL,
    Year_of_Release INTEGER,
    Genre TEXT,
    Publisher TEXT NOT NULL,
    NA_Sales REAL,
    EU_Sales REAL,
    JP_Sales REAL,
    Other_Sales REAL,
    Global_Sales REAL,
    Critic_Score REAL,
    Critic_Count INTEGER,
    User_Score REAL,
    User_Count INTEGER,
    Developer TEXT,
    Rating TEXT,
    FOREIGN KEY (Platform) REFERENCES platforms(Platform),
    FOREIGN KEY (Publisher) REFERENCES publishers(Publisher)
);

-- 4. Copy the 16,715 games from staging_games into games
INSERT INTO games (
    Game_ID, Name, Platform, Year_of_Release, Genre, Publisher,
    NA_Sales, EU_Sales, JP_Sales, Other_Sales, Global_Sales,
    Critic_Score, Critic_Count, User_Score, User_Count, Developer, Rating
)
SELECT
    Game_ID, Name, Platform, Year_of_Release, Genre, Publisher,
    NA_Sales, EU_Sales, JP_Sales, Other_Sales, Global_Sales,
    Critic_Score, Critic_Count, User_Score, User_Count, Developer, Rating
FROM staging_games;

-- 5. Verify row count (should be 16,715) before dropping staging_games
SELECT COUNT(*) AS Total_Loaded_Games FROM games;

-- Remove the temporary staging table after verification
DROP TABLE staging_games;