-- A and B use separate fictional office addresses. Times are UTC.
WITH events(id, utc, account, source_ip, result) AS (
    VALUES
        (101, '2026-11-12 10:00:00', 'lab.asha', '192.0.2.40', 'failure'),
        (102, '2026-11-12 10:01:00', 'lab.leo',  '192.0.2.40', 'failure'),
        (103, '2026-11-12 10:02:00', 'lab.mina', '192.0.2.40', 'failure'),
        (104, '2026-11-12 10:03:00', 'lab.asha', '192.0.2.40', 'success'),
        (201, '2026-11-12 11:00:00', 'lab.noor', '198.51.100.40', 'failure'),
        (202, '2026-11-12 11:01:00', 'lab.noor', '198.51.100.40', 'failure'),
        (203, '2026-11-12 11:02:00', 'lab.noor', '198.51.100.40', 'failure'),
        (204, '2026-11-12 11:03:00', 'lab.noor', '198.51.100.40', 'success'),
        (205, '2026-11-12 11:04:00', 'lab.noor', '198.51.100.40', 'success')
)
SELECT s.id AS success_id, s.account, s.source_ip, COUNT(*) AS failures,
       MIN(f.utc) AS first_failure_utc, s.utc AS success_utc
FROM events AS s
JOIN events AS f ON f.account = s.account AND f.source_ip = s.source_ip
WHERE s.result = 'success' AND f.result = 'failure'
  AND f.utc >= datetime(s.utc, '-10 minutes') AND f.utc < s.utc
  AND NOT EXISTS (
      SELECT 1 FROM events AS prior
      WHERE prior.account = s.account AND prior.source_ip = s.source_ip
        AND prior.result = 'success' AND prior.utc > f.utc AND prior.utc < s.utc
  )
GROUP BY s.id, s.account, s.source_ip, s.utc
HAVING COUNT(*) >= 3
ORDER BY s.utc;
