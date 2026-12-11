CREATE TABLE IF NOT EXISTS tracker_stats (
  id INTEGER PRIMARY KEY,
  metric_name TEXT NOT NULL,
  metric_value INTEGER NOT NULL
);

DELETE FROM tracker_stats;

INSERT INTO tracker_stats (id, metric_name, metric_value) VALUES
  (1, 'Tasks stored', 0),
  (2, 'Streak', 0),
  (3, 'Habits tracked', 1);

SELECT id, metric_name, metric_value
FROM tracker_stats
ORDER BY id;
