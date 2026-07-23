--PREMIER LEAGUE OVERVIEW (PAGE 1)
--total seasons
select count (distinct season) as total_seasons
from pl_matches;

--total matches
select count(*) as total_matches
from pl_matches;

--total goals
select 
sum (fulltimehometeamgoals + fulltimeawayteamgoals) as total_goals
from pl_matches;

-- Total Clubs
SELECT COUNT(*) AS total_clubs
FROM (
    SELECT "hometeam" AS club
    FROM pl_matches

    UNION

    SELECT "awayteam" AS club
    FROM pl_matches
) AS clubs;

-- Average goal per match
SELECT ROUND(
    AVG("fulltimehometeamgoals" + "fulltimeawayteamgoals"),
    2
) AS average_goals_per_match
FROM pl_matches;

-- Goals by season(line chart)
select season,
sum ("fulltimehometeamgoals" + "fulltimeawayteamgoals")
from pl_matches
group by season
order by season asc;


--Full Time Match outcome Distribution (donut chart)
select fulltimeresult,
count (fulltimeresult) as matches
from pl_matches
group by fulltimeresult;

--Most Goals Scored (Horizontal Bar Chart)
SELECT
    home."hometeam" AS club,
    home.home_goals,
    away.away_goals,
    home.home_goals + away.away_goals AS total_goals
FROM (
    SELECT
        "hometeam",
        SUM("fulltimehometeamgoals") AS home_goals
    FROM pl_matches
    GROUP BY "hometeam"
) home
INNER JOIN (
    SELECT
        "awayteam",
        SUM("fulltimeawayteamgoals") AS away_goals
    FROM pl_matches
    GROUP BY "awayteam"
) away
ON home."hometeam" = away."awayteam"
ORDER BY total_goals DESC
LIMIT 10;

--Most Goals Conceded (Horizontal Bar Chart)
select 
home.hometeam as "club",
home.home_conceded + away.away_conceded as total_goals_conceded
from
(select hometeam, 
sum (fulltimeawayteamgoals) as home_conceded
from pl_matches
group by hometeam)home
inner join
(select awayteam,
sum (fulltimehometeamgoals) as away_conceded
from pl_matches
group by awayteam)away
on home.hometeam = away.awayteam
order by total_goals_conceded desc
limit 10;





--MATCH DYNAMICS (PAGE 2)
--Average Home vs Away Goals Per Match by Season(line chart)
SELECT
    season,
    ROUND(AVG(fulltimehometeamgoals), 2) AS avg_home_goals,
    ROUND(AVG(fulltimeawayteamgoals), 2) AS avg_away_goals
FROM pl_matches
GROUP BY season
ORDER BY season;

--Home vs Away Win by Season(line chart)
select
home.season
season,
home.home_wins,
away.away_wins
from 
(select season,
count(*) as home_wins
from pl_matches
where fulltimeresult = 'H'
group by season
)home

inner join

(select season,
count(*) as away_wins
from pl_matches
where fulltimeresult = 'A'
group by season
)away

on home.season = away.season
order by home.season;

--Halftime -> Fulltime Transition
select halftimeresult, fulltimeresult,
count (*) as matches
from pl_matches
group by halftimeresult, fulltimeresult
order by halftimeresult, fulltimeresult;

--Goals scored by match half (clustered column chart)
select 'first half' as half,
sum(halftimehometeamgoals + halftimeawayteamgoals) as goals
from pl_matches

union all

select 'second half ' as half,
sum((fulltimehometeamgoals - halftimehometeamgoals) + (fulltimeawayteamgoals - halftimeawayteamgoals)) as goals
from pl_matches;

--Average Wining Margin By Season
select season,
round (avg (abs(fulltimehometeamgoals - fulltimeawayteamgoals)), 2) as average_winning_margin_by_season
from pl_matches
where fulltimeresult <> 'D'
group by season
order by season;

--Most Common Scoreline (Horizontal Bar Chart)
SELECT fulltimehometeamgoals || '-' || fulltimeawayteamgoals AS scoreline,
COUNT(*) as total_matches
FROM pl_matches
GROUP BY scoreline
ORDER BY total_matches DESC
LIMIT 10;

--ARSENAL 
--Total Wins Across 25 Seasons
SELECT
    COUNT(*) AS total_wins
FROM pl_matches
WHERE (hometeam = 'Arsenal' AND fulltimeresult = 'H')
   OR (awayteam = 'Arsenal' AND fulltimeresult = 'A');

--Total Goals Scored
SELECT
(
    SELECT SUM(fulltimehometeamgoals)
    FROM pl_matches
    WHERE hometeam = 'Arsenal'
)
+
(
    SELECT SUM(fulltimeawayteamgoals)
    FROM pl_matches
    WHERE awayteam = 'Arsenal'
) AS total_goals;

--Win Rate %
SELECT
ROUND(
    (
        SELECT COUNT(*)
        FROM pl_matches
        WHERE (hometeam = 'Arsenal' AND fulltimeresult = 'H')
           OR (awayteam = 'Arsenal' AND fulltimeresult = 'A')
    ) * 100.0 /
    (
        SELECT COUNT(*)
        FROM pl_matches
        WHERE hometeam = 'Arsenal'
           OR awayteam = 'Arsenal'
    ),
2) AS win_rate;

--Best Season
select
home.season,
home.home_points + away.away_points as total_points
from
(select season,
sum (hometeampoints) as home_points
from pl_matches
where hometeam = 'Arsenal'
group by season)home

inner join 

(select season,
sum (awayteampoints) as away_points
from pl_matches
where awayteam = 'Arsenal'
group by season)away

on home.season = away.season
order by total_points desc
limit 1;

--Worst Season
select
home.season,
home.home_points + away.away_points as total_points
from
(select season,
sum (hometeampoints) as home_points
from pl_matches
where hometeam = 'Arsenal'
group by season)home

inner join 

(select season,
sum (awayteampoints) as away_points
from pl_matches
where awayteam = 'Arsenal'
group by season)away

on home.season = away.season
order by total_points asc
limit 1;

--Points By Season
select
home.season,
home.home_points + away.away_points as total_points
from
(select season,
sum (hometeampoints) as home_points
from pl_matches
where hometeam = 'Arsenal'
group by season)home

inner join 

(select season,
sum (awayteampoints) as away_points
from pl_matches
where awayteam = 'Arsenal'
group by season)away

on home.season = away.season
order by season;

--Goals Scored vs Goals Conceded
select 
scored.season,
scored.total_goals_scored,
conceded.total_goals_conceded
from
(select 
home.season,
(home.home_goals + away.away_goals) as total_goals_scored
from 
(select season,
sum(fulltimehometeamgoals) as home_goals
from pl_matches
where hometeam = 'Arsenal'
group by season)home

inner join

(select season,
sum(fulltimeawayteamgoals) as away_goals
from pl_matches
where awayteam = 'Arsenal'
group by season)away

on home.season = away.season) scored

INNER JOIN

(select
home.season,
(home.home_conceded + away.away_conceded) as total_goals_conceded
from
(select season,
sum(fulltimeawayteamgoals) as home_conceded
from pl_matches
where hometeam = 'Arsenal'
group by season)home
inner join
(select season,
sum(fulltimehometeamgoals) as away_conceded
from pl_matches
where awayteam = 'Arsenal'
group by season)away
on home.season = away.season) conceded

on scored.season = conceded.season
order by scored.season;


--Home vs Away Record
SELECT
    'Home' AS venue,

    (
        SELECT COUNT(*)
        FROM pl_matches
        WHERE hometeam = 'Arsenal'
        AND fulltimeresult = 'H'
    ) AS wins,

    (
        SELECT COUNT(*)
        FROM pl_matches
        WHERE hometeam = 'Arsenal'
        AND fulltimeresult = 'D'
    ) AS draws,

    (
        SELECT COUNT(*)
        FROM pl_matches
        WHERE hometeam = 'Arsenal'
        AND fulltimeresult = 'A'
    ) AS losses

union all 


	Select 'Away' as venue,

	(select count(*)
	from pl_matches
	where awayteam = 'Arsenal'
	and fulltimeresult = 'A') as wins,

	(select count (*)
	from pl_matches
	where awayteam = 'Arsenal'
	and fulltimeresult = 'D') as draws,

	(select count (*)
	from pl_matches
	where awayteam = 'Arsenal'
	and fulltimeresult = 'H') as losses

	--Performance vs big 6
	SELECT
    CASE
        WHEN hometeam = 'Arsenal' THEN awayteam
        ELSE hometeam
    END AS opponent,

    COUNT(*) AS played,

    SUM(
        CASE
            WHEN (hometeam = 'Arsenal' AND fulltimeresult = 'H')
              OR (awayteam = 'Arsenal' AND fulltimeresult = 'A')
            THEN 1
            ELSE 0
        END
    ) AS wins,

    SUM(
        CASE
            WHEN fulltimeresult = 'D'
            THEN 1
            ELSE 0
        END
    ) AS draws,

    SUM(
        CASE
            WHEN (hometeam = 'Arsenal' AND fulltimeresult = 'A')
              OR (awayteam = 'Arsenal' AND fulltimeresult = 'H')
            THEN 1
            ELSE 0
        END
    ) AS losses,

    ROUND(
        SUM(
            CASE
                WHEN (hometeam = 'Arsenal' AND fulltimeresult = 'H')
                  OR (awayteam = 'Arsenal' AND fulltimeresult = 'A')
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
    2) AS win_rate

FROM pl_matches

WHERE
    (hometeam = 'Arsenal'
     AND awayteam IN ('Chelsea', 'Liverpool', 'Man City', 'Man United', 'Tottenham'))
OR
    (awayteam = 'Arsenal'
     AND hometeam IN ('Chelsea', 'Liverpool', 'Man City', 'Man United', 'Tottenham'))

GROUP BY opponent
ORDER BY win_rate DESC;

--Most Common Arsenal Scoreline
SELECT
    CASE
        WHEN hometeam = 'Arsenal'
        THEN CONCAT(fulltimehometeamgoals, '-', fulltimeawayteamgoals)

        ELSE CONCAT(fulltimeawayteamgoals, '-', fulltimehometeamgoals)
    END AS scoreline,

    COUNT(*) AS matches

FROM pl_matches

WHERE hometeam = 'Arsenal'
   OR awayteam = 'Arsenal'

GROUP BY scoreline

ORDER BY matches DESC;

--First Half vs Second Half Goals
SELECT
    'First Half' AS half,
    SUM(
        CASE
            WHEN hometeam = 'Arsenal'
            THEN halftimehometeamgoals
            ELSE halftimeawayteamgoals
        END
    ) AS goals
FROM pl_matches
WHERE hometeam = 'Arsenal'
   OR awayteam = 'Arsenal'

   union all 
   
SELECT
    'Second Half' AS half,
    SUM(
        CASE
            WHEN hometeam = 'Arsenal'
            THEN fulltimehometeamgoals - halftimehometeamgoals
            ELSE fulltimeawayteamgoals - halftimeawayteamgoals
        END
    ) AS goals
FROM pl_matches
WHERE hometeam = 'Arsenal'
   OR awayteam = 'Arsenal';