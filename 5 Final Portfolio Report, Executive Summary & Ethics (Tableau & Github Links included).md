# **Final Portfolio Report: Executive Summary and Data Ethics Audit**



**Denoy Bailey**

**Student ID: 20263930**

**Department of Information Technology, University of the Commonwealth Caribbean**

**Introduction to Data Science and Programming (ITT117)**

**19 December 2026**





### **1. Interactive Dashboard Access and Navigation**



##### **Live Tableau Public Dashboard:**



https://public.tableau.com/app/profile/denoy.bailey/viz/VideoGameIndustrySalesCriticalReceptionAnalysis1980-2016/VideoGameDashboard

##### **GitHub Repository:**

https://github.com/denoy-ucc/ITT117-Data-Analytics-Final-Project-Portfolio


###### **How to Use the Dashboard:**



This interactive dashboard pairs with the high-resolution backup screenshot (4. Tableau Dashboard Screenshot.png) and connects directly to the cleaned Excel dataset (16,715 platform-release records representing 11,562 unique game titles, 1980-2016). Reviewers can use the interactive filters for Media Format (Cartridge vs. Disc / Digital) and Console Generation (2nd Gen through 8th Gen plus PC) to view sales trends, regional comparisons, and review score relationships across all charts.





### **2. Executive Summary**



This project looks at global physical retail video game sales and review scores from 1980 to 2016 using Excel, SQLite, and Tableau (Kirubi, 2016).



Across the 16,715 cleaned records, the data covers the physical retail era of console gaming before digital downloads, subscription services, and mobile games became the main ways people buy and play games.



##### **Key Findings**



###### **Media Format Shift (Cartridge vs. Disc / Digital):**



Moving from ROM cartridges to optical discs and digital platforms nearly tripled both the number of games released and total unit sales. Disc / Digital platforms had 12,288 platform releases and 6,478.91M units sold, while Cartridge platforms had 4,427 platform releases and 2,438.48M units sold (Kirubi, 2016).



However, the average sales per game stayed almost the same (0.53M for Disc / Digital compared to 0.55M for Cartridge).



Nintendo used cartridges for a very long time and relied on popular franchises like Mario and Pokémon, which kept average cartridge sales high alongside disc consoles. Overall, Nintendo led all publishers with 1,788.81M global sales across 706 titles.



###### **Console Generation Hardware Lifecycle (7th Gen vs. 8th Gen):**



The 7th Generation (2004-2012) had the highest physical retail numbers in the dataset, reaching 7,272 games and 3,920.10M units sold.



By comparison, the 8th Generation (2011-2016) dropped to 1,739 games and 869.04M units sold (Kirubi, 2016).



Several reasons explain this drop. First, the dataset ends in December 2016, which cuts off the second half of the 8th Generation. Second, early 8th Generation launches had serious setbacks: the Wii U sold poorly, and the Xbox One faced early backlash over disc restrictions, a forced Kinect bundle, and a weak launch game library (Stuart, 2013), leaving the PlayStation 4 to lead early sales with stronger exclusives.



In addition, neither the PlayStation 4 nor the Xbox One supported backwards compatibility at launch in 2013, which forced players to set aside their 7th Generation libraries and slowed early adoption. Microsoft later began rolling out software-based backwards compatibility for select Xbox 360 titles in 2015, while the PS4 remained without native backwards compatibility throughout its lifecycle.



###### **Regional Market Divergence (Western Markets vs. Japan):**



Game preferences differed sharply by region. North America and Europe bought large amounts of Action (1,410.07M global; 684.40M NA), Sports (1,184.76M global; 616.26M NA), and Shooter games (951.36M global; 512.03M NA compared to 29.07M JP).



Western publishers like Electronic Arts and Activision drove these numbers with franchises based on sports and military themes such as Call of Duty, FIFA, Madden, and NBA 2K. On the other hand, Japan had its highest genre sales in Role-Playing games (150.30M JP), favored handheld consoles, and bought heavily from Japanese publishers like Nintendo (458.15M JP) and Namco Bandai Games (127.85M JP), reflecting strong familiarity with Japanese RPGs, anime, and manga.



###### **Commercial Sales vs. Review Scores:**



At first glance, the top-selling games list includes several titles with average or mixed critic scores, such as Wii Play (58 critic score, 28.92M units), Kinect Adventures! (61 critic score, 21.81M units), and Wii Sports (76 critic score, 82.53M units).



Looking closer at how those games were sold shows that they were bundled with consoles or accessories rather than bought separately, so their sales numbers grew alongside console hardware sales (IGN, 2025). Once bundled games are separated from standalone releases, high review scores match up much better with major commercial hits, such as Grand Theft Auto V (97 critic score, 21.04M units on PS3 alone). On a logarithmic Global Sales scale, the trendline shows a weak positive association that is statistically significant (R^2 = 0.125, p < 0.0001), meaning critic scores explain about 12.5% of the variance in sales.



##### **Recommendations**



* **Tailor Games to Regional Tastes**: Publishers releasing games worldwide should adjust their genre focus and marketing for each region instead of expecting Shooter or Sports games to sell the same way in Japan as they do in North America.



* **Separate Bundled Games When Measuring Success**: Analysts comparing sales against review scores should separate console pack-in titles from standalone games so bundled hardware sales do not distort their conclusions.



* **Build Consumer Trust at Console Launch**: Console makers launching new hardware should avoid restrictive disc policies or forced accessory bundles and focus on having strong exclusive games ready on day one.



* **Support Backwards Compatibility at Launch**: Letting players bring their existing game libraries to a new console lowers the cost of upgrading and helps keep players active while new games are still being developed.





### **3. Data Ethics, Bias, and Limitations Audit**



##### **Privacy and Data Source:**



The dataset (Video\_Games\_Sales\_as\_at\_22\_Dec\_2016.csv) is publicly available on Kaggle and combines VGChartz physical sales estimates with Metacritic review scores (Kirubi, 2016). It only records commercial video game titles and sales totals, so it contains no personal user information or privacy risks.



##### **Limitations and Biases in the Data:**



* **2016 Cutoff and Industry Changes:** The dataset stops in December 2016, so it only covers physical retail sales and leaves out modern digital downloads, subscription services like Game Pass, free-to-play games, and mobile gaming. A modern publisher cannot rely on physical unit sales from 2016 to predict current revenue.



* **Missing Early Review Scores:** Many older games are missing Critic\_Score and User\_Score values because websites like Metacritic did not exist in the early years of video games. Analyzing only reviewed games leans toward newer, higher-budget releases.



* **Missing Age Ratings:** Many early games and Japanese releases have no ESRB Rating because the ESRB was established in 1994 following U.S. Senate hearings on video game violence that focused heavily on games like Mortal Kombat and Night Trap (Entertainment Software Rating Board, 2019), and Japan uses its own rating board.



* **Low PC Game Coverage:** PC games make up a very small part of this dataset compared to consoles because early PC sales were harder to track through physical retail stores.



* **Grouped Regional Sales and Missing Player Info:** Sales outside North America, Europe, and Japan are combined into a single Other\_Sales column, which hides trends in regions like Latin America, Africa, and the rest of Asia. The dataset also includes no details about player age, gender, or income.



* **Hardware Bundle Distortion:** Because the dataset does not label which games came bundled with a console, someone reading the numbers without context could mistake pack-in titles like Wii Sports for regular store purchases.



##### **Conclusion:**



As a historical record of physical console sales from 1980 to 2016, this dataset clearly shows how media formats changed, how regional tastes differ, and how review scores relate to standalone hits. However, for making business decisions today, it would need to be combined with modern digital sales, PC and mobile data, and player demographic information.





### **4. References**



Entertainment Software Rating Board. (2019, November 22). Prologue and Part 1: Doom to the power of ten. https://www.esrb.org/about/prologue-and-part-1-doom-to-the-power-of-ten/



IGN. (2025, February 18). The 10 best-selling video games of all time. https://www.ign.com/articles/best-selling-video-games-of-all-time-grand-theft-auto-minecraft-tetris



Kirubi, R. (2016, December 22). Video game sales with ratings \[Dataset]. Kaggle. https://www.kaggle.com/datasets/rush4ratio/video-game-sales-with-ratings



Stuart, K. (2013, June 19). Xbox One DRM restrictions dropped after gamer outcry. The Guardian. https://www.theguardian.com/technology/2013/jun/19/xbox-one-drm-second-hand-restrictions-abandoned

