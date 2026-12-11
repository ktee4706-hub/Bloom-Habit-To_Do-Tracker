CREATE TABLE IF NOT EXISTS tracker_stats (
  id INTEGER PRIMARY KEY,
  metric_name TEXT NOT NULL,
  metric_value INTEGER NOT NULL
);

INSERT INTO tracker_stats (id, metric_name, metric_value) VALUES
  (1, 'Tasks stored', 12),
  (2, 'Streak', 5),
  (3, 'Completed habits', 8);

SELECT id, metric_name, metric_value
FROM tracker_stats
ORDER BY id;

UPDATE tracker_stats
SET metric_value = metric_value + 1
WHERE metric_name = 'Streak';

UPDATE tracker_stats
SET metric_value = metric_value + 1
WHERE metric_name = 'Completed habits';

SELECT '--- After Update ---';
SELECT id, metric_name, metric_value
FROM tracker_stats
ORDER BY id;
