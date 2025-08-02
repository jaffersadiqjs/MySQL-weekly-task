-- Who listened to which song
SELECT u.user_id, u.name, s.song_id, s.title
FROM play_history ph
JOIN users u ON u.user_id = ph.user_id
JOIN songs s ON s.song_id = ph.song_id;

-- Top songs by play count
SELECT s.song_id, s.title, COUNT(*) AS play_count
FROM play_history ph
JOIN songs s ON s.song_id = ph.song_id
GROUP BY s.song_id, s.title
ORDER BY play_count DESC;

-- Most played artists
SELECT ar.artist_id, ar.name, COUNT(*) AS plays
FROM play_history ph
JOIN songs s ON s.song_id = ph.song_id
JOIN artists ar ON ar.artist_id = s.artist_id
GROUP BY ar.artist_id, ar.name
ORDER BY plays DESC;

-- Users who listened to same artist >10 times
SELECT DISTINCT ph.user_id
FROM play_history ph
WHERE (
  SELECT COUNT(*) FROM play_history ph2
  WHERE ph2.user_id = ph.user_id
    AND ph2.song_id IN (
      SELECT song_id FROM songs WHERE artist_id = (
        SELECT artist_id FROM songs WHERE song_id = ph.song_id
      )
    )
) > 10;

-- User listening category
SELECT u.user_id, u.name, COUNT(ph.play_id) AS total_plays,
       CASE
         WHEN COUNT(ph.play_id) > 1000 THEN 'Heavy'
         WHEN COUNT(ph.play_id) > 100 THEN 'Moderate'
         ELSE 'Light'
       END AS listener_category
FROM users u
JOIN play_history ph ON ph.user_id = u.user_id
GROUP BY u.user_id, u.name;

-- Romantic songs filter
SELECT song_id, title FROM songs WHERE title LIKE '%Love%';
