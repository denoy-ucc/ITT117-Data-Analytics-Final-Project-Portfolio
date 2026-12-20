# **Problem Definition and Data Dictionary**



**Denoy Bailey  
Student ID: 20263930  
Department of Information Technology, University of the Commonwealth Caribbean  
Introduction to Data Science and Programming (ITT117)
19 December 2026**

**Dataset:** **Video Game Sales with Ratings ('Video\_Games\_Sales\_as\_at\_22\_Dec\_2016.csv')**



### **1. Problem Definition and Research Questions**



This project explores trends in global video game sales and review scores from 1980 to 2016. My analysis focuses on four main research questions:



1. **Media Format Shift (ROM Cartridges vs. Optical Discs and Digital):** How did total game sales volume, title release output, and average sales per title change when the industry moved from ROM cartridges to optical discs and digital platforms?
2. **Console Generation Hardware Lifecycle:** How did total game sales volume and title release output shift during the transition from 7th Generation consoles (2004–2012) to 8th Generation consoles (2011–2016), and what industry factors help explain that change?
3. **Regional Market Divergence:** How much did Japanese player preferences (such as handheld games, RPGs, and domestic publishers) differ from Western markets (North America and Europe, which favored Action, Sports, and Shooter games)?
4. **Commercial Sales vs. Review Scores:** Did high global game sales depend on high critic review scores, or did bundled titles and popular franchises still sell well regardless of their ratings?



### **2. Dataset Overview and Key Structure**



##### **Source and Scope**



The dataset ('Video\_Games\_Sales\_as\_at\_22\_Dec\_2016.csv') was downloaded from Kaggle ('rush4ratio/video-game-sales-with-ratings').



It combines physical retail game sales (originally from VGChartz) with review scores (from Metacritic), covering 16,719 rows and 16 columns for games released between 1980 and 2016. It contains no Personally Identifiable Information (PII), as it only tracks commercial video game titles and sales numbers.

The 16,715 cleaned rows represent platform-specific releases across 11,562 unique game titles, since multi-platform games appear once per console.

##### **Primary and Foreign Keys**



When I inspected the data in Excel and Power Query, I found that neither Name alone nor the combination of Name and Platform could serve as a reliable Primary Key. Exact duplicates like Madden NFL 13 on PS3, blank titles on GEN, and remakes released in different years like Need for Speed: Most Wanted created 5 overlapping pairs (10 rows total). To solve this, I created a Game\_ID column numbered 1 to 16,715 as the Primary Key so every row has a unique identifier, while Platform and Publisher act as Foreign Keys linking to separate lookup tables.



##### **Initial Data Quality Issues Found**



* **Numbers Stored as Text:** 'Year\_of\_Release' imported as text because of "N/A" entries, and 'User\_Score' imported as text because of "tbd" ("to be determined") entries.



* **Missing Values:** Several columns ('Name', 'Genre', 'Publisher', 'Critic\_Score', 'Critic\_Count', 'User\_Score', 'User\_Count', 'Developer', and 'Rating') contained blank or missing values that needed cleaning before running calculations.



### **3. Data Dictionary Part 1: Original Dataset (Raw Data)**



**Worksheet Tab:** Raw Data (16 Columns x 16,719 Rows)



Shows the original columns, data types, and data issues in the raw CSV file before any cleaning was done.



|Column Name|Raw Type|Target Type|Key / Role|Notes|
|-|-|-|-|-|
|'Name'|Text|VARCHAR|Text / Category|Title of the video game. Contains 2 blank rows on GEN (1993) removed during cleaning.|
|'Platform'|Text|VARCHAR|Foreign Key (FK)|Console or PC platform code (e.g., PS2, X360, Wii, DS, PC). No blanks (NOT NULL); links to Platforms.|
|'Year\_of\_Release'|Text|INT|Numeric / Temporal|4-digit release year (1980-2016). Imported as Text due to "N/A" strings; converted to numbers/blanks.|
|'Genre'|Text|VARCHAR|Text / Category|Main game category (e.g., Action, Sports, Shooter, Role-Playing). Has 2 missing values alongside blank titles.|
|'Publisher'|Text|VARCHAR|Foreign Key (FK)|Company that published the game (e.g., Nintendo, Electronic Arts). Has "N/A" and blanks; links to Publishers.|
|'NA\_Sales'|Decimal|FLOAT|Numeric Measure|North American sales in millions of units (>= 0.00).|
|'EU\_Sales'|Decimal|FLOAT|Numeric Measure|European sales in millions of units (>= 0.00).|
|'JP\_Sales'|Decimal|FLOAT|Numeric Measure|Japanese sales in millions of units (>= 0.00).|
|'Other\_Sales'|Decimal|FLOAT|Numeric Measure|Rest-of-world sales (outside NA, EU, and JP) in millions of units (>= 0.00).|
|'Global\_Sales'|Decimal|FLOAT|Numeric Measure|Total worldwide sales in millions of units (sum of regional sales, with minor rounding differences).|
|'Critic\_Score'|Integer|INT / FLOAT|Numeric Metric|Average Metacritic critic score (0-100 scale). Blank for many older or smaller releases.|
|'Critic\_Count'|Integer|INT|Numeric Metric|Number of critic reviews used to calculate Critic\_Score. Can be blank.|
|'User\_Score'|Text|FLOAT|Numeric Metric|Average Metacritic user score (0.0-10.0 scale). Imported as Text due to "tbd" entries; converted to decimals/blanks.|
|'User\_Count'|Integer|INT|Numeric Metric|Number of user ratings submitted on Metacritic. Can be blank.|
|'Developer'|Text|VARCHAR|Text / Category|Studio that developed the game (e.g., Ubisoft Montreal, Nintendo). Missing for many pre-2000 titles.|
|'Rating'|Text|VARCHAR|Text / Category|ESRB age rating (E, T, M, E10+, K-A, AO, RP). Missing for many Japanese games and pre-1994 releases.|

## 

### **4. Data Dictionary Part 2: Cleaned and Transformed Dataset (Cleaned Data)**



**Worksheet Tab:** Cleaned Data (20 Columns x 16,715 Rows)



After removing 4 duplicate/corrupt rows (16,719 to 16,715), fixing "N/A" and "tbd" text entries, and adding 4 new identifier/calculated columns ('Game\_ID', 'Media\_Format', 'Console\_Generation', and 'Score\_Discrepancy'), the cleaned table has 20 columns.



### Cleaned Original Columns and Primary Key (Columns A-Q)

|Col|Column Name|Data Type|Key / Role|Cleaning Applied|
|-|-|-|-|-|
|A|'Game\_ID'|Integer|Primary Key (PK)|Added Column. Sequential ID (1 to 16,715) giving every row a unique primary key (NOT NULL, no duplicates).|
|B|'Name'|Text|Text / Category|Extra spaces trimmed and 2 blank GEN rows removed (16,715 valid game titles).|
|C|'Platform'|Text|Foreign Key (FK)|Standardized uppercase platform codes (NOT NULL); connects to the Platforms table.|
|D|'Year\_of\_Release'|Integer|Numeric / Temporal|Replaced "N/A" text strings with true blanks (NULL) and formatted valid years (1980-2016) as integers.|
|E|'Genre'|Text|Text / Category|Verified clean genre labels across all 16,715 rows (NOT NULL).|
|F|'Publisher'|Text|Foreign Key (FK)|Replaced "N/A" and blank cells with "Unknown" so every game links cleanly to the Publishers table.|
|G|'NA\_Sales'|Decimal|Numeric Measure|North American sales in millions of units (M); >= 0.00 across all 16,715 rows.|
|H|'EU\_Sales'|Decimal|Numeric Measure|European sales in millions of units (M); >= 0.00 across all 16,715 rows.|
|I|'JP\_Sales'|Decimal|Numeric Measure|Japanese sales in millions of units (M); >= 0.00 across all 16,715 rows.|
|J|'Other\_Sales'|Decimal|Numeric Measure|Rest-of-world sales in millions of units (M); >= 0.00 across all 16,715 rows.|
|K|'Global\_Sales'|Decimal|Numeric Measure|Total global sales in millions of units (M); >= 0.01 across all 16,715 rows.|
|L|'Critic\_Score'|Integer|Numeric Metric|Critic score (0-100 scale); left blank (NULL) where no critic score was recorded.|
|M|'Critic\_Count'|Integer|Numeric Metric|Number of critic reviews; left blank (NULL) where unreviewed.|
|N|'User\_Score'|Decimal|Numeric Metric|Replaced "tbd" strings with true blanks (NULL) and converted valid scores to numeric decimals (0.0-10.0).|
|O|'User\_Count'|Integer|Numeric Metric|Number of user ratings; left blank (NULL) where unreviewed.|
|P|'Developer'|Text|Text / Category|Replaced blank studio cells with "Unknown".|
|Q|'Rating'|Text|Text / Category|Replaced blank age rating cells with "Unrated" while keeping valid ESRB ratings (E, T, M, E10+, etc.).|

### 

### **New Calculated Columns Added in Excel (Columns R-T)**



|Col|Column Name|Data Type|Key / Role|Formula Logic|
|-|-|-|-|-|
|R|'Media\_Format'|Text|Calculated Category|Added for RQ1. Uses 'IF(OR(...))' to group cartridge consoles ("Cartridge", 4,427 rows) vs. disc and digital platforms ("Disc / Digital", 12,288 rows).|
|S|'Console\_Generation'|Text|Calculated Category|Added for RQ2. Uses 'IFS(OR(...))' to group individual platforms into hardware generations (2nd Gen through 8th Gen plus PC).|
|T|'Score\_Discrepancy'|Decimal|Calculated Metric|Exploratory metric created to compare critic and user scores on the same 100-point scale across 7,015 reviewed games (positive = critics rated higher, negative = users rated higher). Uses 'IF(AND(...), VALUE(L2)-(VALUE(N2)\*10), "")'. I discovered that many titles lacked user reviews and the dataset skewed toward online critic coverage, so the final RQ4 analysis focuses on critic scores and hardware bundle distortion. This column is retained for completeness.|



