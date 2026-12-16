-- First SQL practice: run these in pgAdmin's Query Tool against cyber_analytics.
-- Step 1 creates a small table so the queries have something to bite on.

CREATE TABLE auth_logs (
    id          SERIAL PRIMARY KEY,
    ts          TIMESTAMP NOT NULL,
    username    TEXT NOT NULL,
    source_ip   TEXT NOT NULL,
    country     TEXT,
    status      TEXT CHECK (status IN ('success', 'failure'))
);

INSERT INTO auth_logs (ts, username, source_ip, country, status) VALUES
  ('2026-12-14 08:02', 'alice',   '10.0.0.5',     'US', 'success'),
  ('2026-12-14 08:15', 'bob',     '10.0.0.6',     'US', 'success'),
  ('2026-12-14 02:11', 'alice',   '203.0.113.9',  'RU', 'failure'),
  ('2026-12-14 02:12', 'alice',   '203.0.113.9',  'RU', 'failure'),
  ('2026-12-14 02:13', 'alice',   '203.0.113.9',  'RU', 'failure'),
  ('2026-12-14 02:14', 'alice',   '203.0.113.9',  'RU', 'success'),
  ('2026-12-14 09:40', 'charlie', '10.0.0.7',     'US', 'failure'),
  ('2026-12-14 09:41', 'charlie', '10.0.0.7',     'US', 'success');

-- Q1: failed logins per user
SELECT username, COUNT(*) AS failures
FROM auth_logs
WHERE status = 'failure'
GROUP BY username
ORDER BY failures DESC;

-- Q2: top source IPs by failures (spraying / brute-force sources)
SELECT source_ip, COUNT(*) AS failures, COUNT(DISTINCT username) AS users_targeted
FROM auth_logs
WHERE status = 'failure'
GROUP BY source_ip
ORDER BY failures DESC;

-- Q3: users with failures AND a success (possible takeover) — uses a CTE + JOIN
WITH failed AS (
    SELECT username, COUNT(*) AS failures
    FROM auth_logs WHERE status = 'failure' GROUP BY username
)
SELECT f.username, f.failures
FROM failed f
JOIN auth_logs a ON a.username = f.username AND a.status = 'success'
GROUP BY f.username, f.failures
ORDER BY f.failures DESC;

-- Q4: daily login trend
SELECT DATE(ts) AS day, status, COUNT(*) AS events
FROM auth_logs
GROUP BY day, status
ORDER BY day, status;

-- Stretch goal (window function): number each user's events in time order
SELECT username, ts, status,
       ROW_NUMBER() OVER (PARTITION BY username ORDER BY ts) AS event_no
FROM auth_logs
ORDER BY username, ts;
