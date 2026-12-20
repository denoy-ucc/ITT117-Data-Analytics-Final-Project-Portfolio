# Video Game Industry Sales & Critical Reception Analysis (1980–2016)
**UCC ITT117 Introduction to Data Science and Programming — Final Project Portfolio**

## Project Overview
This project analyzes global physical retail video game sales and review scores from 1980 to 2016 using **Excel**, **SQLite**, and **Tableau**. Based on a cleaned Kaggle dataset ("Video_Games_Sales_as_at_22_Dec_2016.csv") of **16,715 platform-release records across 11,562 unique game titles** (originally 16,719 rows combining VGChartz sales and Metacritic scores), it serves as a historical examination of the physical retail era prior to modern digital downloads, subscriptions, and mobile gaming.

To resolve duplicates, blank titles, and remakes across overlapping rows, a unique **Game_ID** Primary Key (1–16,715) was created, with **Platform** and **Publisher** acting as Foreign Keys linking to separate lookup tables.

## Live Interactive Dashboard
- **Tableau Public Dashboard:** [View Interactive Dashboard](https://public.tableau.com/app/profile/denoy.bailey/viz/VideoGameIndustrySalesCriticalReceptionAnalysis1980-2016/VideoGameDashboard)
- **How to Use:** Filter the charts by **Media Format** (Cartridge vs. Disc / Digital) and **Console Generation** (2nd Gen through 8th Gen plus PC) to explore sales trends, regional comparisons, and review score relationships.

![Tableau Dashboard Screenshot](4%20Tableau%20Dashboard%20Screenshot.png)

## Research Questions
1. **Media Format Shift:** How did total sales, title output, and average sales per title change moving from ROM cartridges to optical discs and digital platforms?
2. **Console Generation Lifecycle:** How did sales and output shift between the 7th Generation (2004–2012) and 8th Generation (2011–2016), and what industry factors explain that change?
3. **Regional Market Divergence:** How did Japanese player preferences (handhelds, RPGs, domestic publishers) differ from Western markets (North America and Europe)?
4. **Sales vs. Review Scores:** Did high global sales depend on high critic scores, or did bundled titles and popular franchises sell well regardless of ratings?

## Key Findings at a Glance
- **Media Format Shift:** Disc/Digital platforms nearly tripled total releases and sales (**12,288 titles / 6,478.91M units**) compared to Cartridge platforms (**4,427 titles / 2,438.48M units**), yet average sales per game stayed nearly identical (**0.53M vs. 0.55M**) thanks to Nintendo's flagship cartridge franchises (*Mario*, *Pokémon*).
- **Console Lifecycle:** The 7th Generation peaked at **7,272 games / 3,920.10M units**, dropping to **1,739 games / 869.04M units** in the 8th Generation due to the December 2016 cutoff, early Wii U and Xbox One setbacks, and the lack of launch backwards compatibility on PS4 and Xbox One.
- **Regional Divergence:** North America and Europe favored **Action**, **Sports**, and **Shooter** titles from Western publishers (EA, Activision), while Japan led in **Role-Playing** games (**150.30M JP**), handhelds, and domestic publishers (Nintendo, Namco Bandai Games).
- **Sales vs. Critic Scores:** Modestly rated top-sellers like *Wii Play* (58 score, 28.92M units) and *Kinect Adventures!* (61 score, 21.81M units) were distorted by **hardware bundling**. Once separated from pack-ins, critic scores align much more closely with standalone blockbusters like *Grand Theft Auto V* (97 score, 21.04M units on PS3). The dashboard scatter plot uses a logarithmic Global Sales scale and shows a **weak positive association that is statistically significant (R^2 = 0.125, p < 0.0001)**.

## Data Ethics & Limitations Summary
- **Privacy:** The dataset is publicly available and contains **no Personally Identifiable Information (PII)**.
- **Key Limitations:** Excludes post-2016 digital, subscription, and mobile markets; misses early Metacritic scores and pre-1994 or Japanese ESRB ratings; underrepresents PC games; groups regions outside North America, Europe, and Japan into "Other_Sales"; omits player demographics; and does not explicitly label console pack-in bundles.

## Repository Contents
- **Data Dictionary** — Full variable documentation, data types, keys, and initial data quality notes.
- **Executive Summary & Data Ethics Audit** — Complete narrative analysis, recommendations, bias critique, and references.
- **Excel Workbook (.xlsx)** — Raw data, cleaned dataset, cleaning log, dynamic formulas, and descriptive statistics.
- **SQL Script (.sql) & Outputs** — Normalized tables and analytical queries answering the research questions.
- **4. Tableau Dashboard Screenshot.png** — High-resolution backup image of the interactive Tableau dashboard.

## References
- Entertainment Software Rating Board. (2019, November 22). *Prologue and Part 1: Doom to the power of ten.* https://www.esrb.org/about/prologue-and-part-1-doom-to-the-power-of-ten/
- IGN. (2025, February 18). *The 10 best-selling video games of all time.* https://www.ign.com/articles/best-selling-video-games-of-all-time-grand-theft-auto-minecraft-tetris
- Kirubi, R. (2016, December 22). *Video game sales with ratings* [Dataset]. Kaggle. https://www.kaggle.com/datasets/rush4ratio/video-game-sales-with-ratings
- Stuart, K. (2013, June 19). *Xbox One DRM restrictions dropped after gamer outcry.* The Guardian. https://www.theguardian.com/technology/2013/jun/19/xbox-one-drm-second-hand-restrictions-abandoned
