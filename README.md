# Premier League Dashboard | 2000-2025

A data analytics project exploring 25 seasons of Premier League football (2000/2001 – 2024/2025) using SQL and Power BI. The dashboard covers league-wide trends, match dynamics, and a dedicated deep-dive into Arsenal's performance across the same period.

---

## Tools & Technologies

- **PostgreSQL**: data storage and query-based analysis
- **pgAdmin**: SQL development and query execution
- **Power BI Desktop**: dashboard design and visualisation
- **Excel**: initial data cleaning and preparation

---

## Dataset

- Source: Kaggle
- Coverage: Premier League match results and statistics, 2000/2001 to 2024/2025
- Records: 9,500 matches across 25 seasons
- Key fields: Match date, season, matchweek, home team, away team, full-time result, half-time result, goals scored, goals conceded, referee, shots, cards, corners

---

## Dashboard Structure

The dashboard is organised across three pages:

### Page 1 — Overview
A league-wide summary covering the full 25-season dataset.

**KPIs:** Total Goals · Total Clubs · Total Matches · Total Seasons · Avg Goals Per Match

**Visuals:**
- Total Goals by Season *(line chart)*
- Match Result Distribution — Home Win / Draw / Away Win *(donut chart)*
- Top 10 Clubs by Goals Scored *(bar chart)*
- Top 10 Clubs by Goals Conceded *(bar chart)*

---

### Page 2 — Match Dynamics
A deeper look at how Premier League matches play out beyond just the result.

**Visuals:**
- Average Home vs Away Goals Per Match by Season *(line chart)*
- Overall Match Results Distribution — Home Wins, Away Wins, Draws *(bar chart)*
- Halftime → Fulltime Result Transitions *(matrix)*
- Goals by Period — First Half vs Second Half *(donut chart)*
- Top 10 Most Common Scorelines *(horizontal bar chart)*

---

### Page 3 — Arsenal FC
A 25-season performance analysis focused exclusively on Arsenal (2000/2001 – 2024/2025).

**KPIs:** Total Points · Total Wins · Win Rate % · Highest Points Season · Lowest Points Season

**Visuals:**
- Points by Season *(line chart)*
- Goals Scored vs Goals Conceded by Season *(clustered column chart)*
- Home vs Away Record *(stacked bar chart)*
- Performance vs Top 5 Rivals — Chelsea, Liverpool, Man United, Man City, Tottenham *(table)*
- Top 10 Most Common Arsenal Scorelines *(horizontal bar chart)*
- First Half vs Second Half Goals *(donut chart)*

---

## Key Findings

- Arsenal are the highest-scoring club in the dataset with 1,809 goals across 25 seasons
- Home teams win 45.79% of matches — away wins (29.51%) and draws (24.71%) make up the rest
- 55.54% of Premier League goals are scored in the second half
- The most common scoreline across 25 seasons is 1-1 (1,049 matches)
- Teams leading at half-time go on to win 80% of the time (2,670 out of 3,335 cases)
- Arsenal's best season was 2003/04 with 90 points (The Invincibles)
- Arsenal's lowest points tally was 56, with a 57.26% win rate across all 25 seasons
- Arsenal's record against Tottenham is the strongest of their top 5 rivalries — 23 wins from 50 matches
