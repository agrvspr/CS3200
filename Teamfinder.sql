USE team_finder;

/* Players free at the time slot who play the same game */

SELECT g.game_title, ts.day_of_week, ts.start_time, COUNT(*) AS available_players
FROM availability a
JOIN game g ON g.game_id = a.game_id
JOIN time_slot ts ON ts.time_slot_id = a.time_slot_id
GROUP BY g.game_title, ts.day_of_week, ts.start_time
ORDER BY available_players DESC
LIMIT 10;


/* Activity by region */

SELECT r.region_code,
       IFNULL(p.players, 0) AS players,
       IFNULL(l.lobbies, 0) AS lobbies,
       IFNULL(l.finished, 0) AS finished_lobbies
FROM region r
LEFT JOIN (SELECT region_id, COUNT(*) AS players
           FROM player
           GROUP BY region_id) p ON p.region_id = r.region_id
LEFT JOIN (SELECT region_id, COUNT(*) AS lobbies,
                  SUM(game_ended IS NOT NULL) AS finished
           FROM lobby
           GROUP BY region_id) l ON l.region_id = r.region_id
ORDER BY players DESC, lobbies DESC, r.region_code;

/* How flexible are players' schedules, per game? */ 

SELECT g.game_title,
       COUNT(x.player_id) AS players_with_availability,
       IFNULL(ROUND(AVG(x.slots), 2), 0) AS avg_slots_per_player
FROM game g
LEFT JOIN (SELECT game_id, player_id, COUNT(*) AS slots
           FROM availability
           GROUP BY game_id, player_id) x ON x.game_id = g.game_id
GROUP BY g.game_id, g.game_title
ORDER BY avg_slots_per_player DESC, g.game_title;

/* How full is each lobby */
SELECT l.lobby_id, g.game_title, l.max_size, COUNT(lm.player_id) AS members
FROM lobby l
JOIN game g ON g.game_id = l.game_id
LEFT JOIN lobby_member lm ON lm.lobby_id = l.lobby_id
GROUP BY l.lobby_id, g.game_title, l.max_size;

/* find compatible teammates for player 2 in game 1 in the same region, share the same play preference, have at least one common available time slot and are within one rank tier of that player */

SELECT
    p2.player_id,
    p2.username,
    p2.tag,
    r2.rank_name,
    pr.priority_label,
    ts.day_of_week,
    ts.start_time,
    ts.end_time
FROM player AS p1
JOIN player_game AS pg1
    ON p1.player_id = pg1.player_id
JOIN player_game AS pg2
    ON pg1.game_id = pg2.game_id
    AND pg1.priority_id = pg2.priority_id
    AND pg1.player_id <> pg2.player_id
JOIN player AS p2
    ON pg2.player_id = p2.player_id
    AND p1.region_id = p2.region_id
JOIN rank_tier AS r1
    ON pg1.rank_id = r1.rank_id
    AND pg1.game_id = r1.game_id
JOIN rank_tier AS r2
    ON pg2.rank_id = r2.rank_id
    AND pg2.game_id = r2.game_id
JOIN availability AS a1
    ON pg1.player_id = a1.player_id
    AND pg1.game_id = a1.game_id
JOIN availability AS a2
    ON pg2.player_id = a2.player_id
    AND pg2.game_id = a2.game_id
    AND a1.time_slot_id = a2.time_slot_id
JOIN time_slot AS ts
    ON a1.time_slot_id = ts.time_slot_id
JOIN priority AS pr
    ON pg2.priority_id = pr.priority_id
WHERE p1.player_id = 2
  AND pg1.game_id = 1
  AND r2.rank_order >= r1.rank_order - 1
  AND r2.rank_order <= r1.rank_order + 1
  AND r1.rank_name <> 'Unranked'
  AND r2.rank_name <> 'Unranked'
ORDER BY p2.player_id, ts.day_of_week, ts.start_time;

SELECT
    p.player_id,
    p.username,
    p.tag,
    g.game_title,
    r.region_code,
    ts.day_of_week,
    ts.start_time,
    ts.end_time
FROM availability AS a
JOIN player AS p
    ON a.player_id = p.player_id
JOIN game AS g
    ON a.game_id = g.game_id
JOIN region AS r
    ON p.region_id = r.region_id
JOIN time_slot AS ts
    ON a.time_slot_id = ts.time_slot_id
LEFT JOIN lobby AS l
    ON a.game_id = l.game_id
    AND p.region_id = l.region_id
    AND a.time_slot_id = l.time_slot_id
WHERE a.game_id = 1
  AND l.lobby_id IS NULL
ORDER BY r.region_code, ts.day_of_week, ts.start_time, p.player_id;
