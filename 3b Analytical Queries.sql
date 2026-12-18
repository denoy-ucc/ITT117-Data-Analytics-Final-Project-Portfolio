-- Query 1 (RQ1): Compare game count and global sales by Media Format (Cartridge vs. Disc / Digital)
SELECT 
    platforms.Media_Format,
    COUNT(games.Game_ID) AS Total_Games,
    ROUND(SUM(games.Global_Sales), 2) AS Total_Global_Sales_M,
    ROUND(AVG(games.Global_Sales), 2) AS Avg_Sales_Per_Game_M
FROM games
INNER JOIN platforms 
    ON games.Platform = platforms.Platform
GROUP BY platforms.Media_Format
ORDER BY Total_Global_Sales_M DESC;

-- Query 2 (RQ2): Compare game count and global sales by Console Generation
SELECT 
    platforms.Console_Generation,
    COUNT(games.Game_ID) AS Total_Games,
    ROUND(SUM(games.Global_Sales), 2) AS Total_Global_Sales_M,
    ROUND(AVG(games.Global_Sales), 2) AS Avg_Sales_Per_Game_M
FROM games
INNER JOIN platforms 
    ON games.Platform = platforms.Platform
GROUP BY platforms.Console_Generation
ORDER BY Total_Global_Sales_M DESC;

-- Query 3 (RQ3): Top 10 publishers (with 50+ releases) by regional and global sales
SELECT 
    publishers.Publisher,
    COUNT(games.Game_ID) AS Total_Games,
    ROUND(SUM(games.NA_Sales), 2) AS NA_Sales_M,
    ROUND(SUM(games.EU_Sales), 2) AS EU_Sales_M,
    ROUND(SUM(games.JP_Sales), 2) AS JP_Sales_M,
    ROUND(SUM(games.Global_Sales), 2) AS Total_Global_Sales_M
FROM games
INNER JOIN publishers 
    ON games.Publisher = publishers.Publisher
WHERE publishers.Publisher IS NOT NULL 
  AND publishers.Publisher != ''
  AND publishers.Publisher != 'Unknown'
GROUP BY publishers.Publisher
HAVING COUNT(games.Game_ID) >= 50
ORDER BY Total_Global_Sales_M DESC
LIMIT 10;

-- Query 4 (RQ4): Top 15 highest-selling reviewed games comparing commercial sales and review scores
SELECT 
    Name,
    Platform,
    Year_of_Release,
    Global_Sales,
    Critic_Score,
    User_Score
FROM games
WHERE Critic_Score IS NOT NULL
ORDER BY Global_Sales DESC
LIMIT 15;

-- Query 5 (RQ1, RQ3, RQ4): Genre performance on Disc / Digital platforms (100+ releases)
SELECT 
    games.Genre,
    COUNT(games.Game_ID) AS Total_Games,
    ROUND(SUM(games.NA_Sales), 2) AS NA_Sales_M,
    ROUND(SUM(games.JP_Sales), 2) AS JP_Sales_M,
    ROUND(SUM(games.Global_Sales), 2) AS Total_Global_Sales_M,
    ROUND(AVG(games.Critic_Score), 1) AS Avg_Critic_Score
FROM games
INNER JOIN platforms 
    ON games.Platform = platforms.Platform
WHERE platforms.Media_Format = 'Disc / Digital'
  AND games.Genre IS NOT NULL AND games.Genre != ''
GROUP BY games.Genre
HAVING COUNT(games.Game_ID) >= 100
ORDER BY Total_Global_Sales_M DESC;