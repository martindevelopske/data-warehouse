-- ── Point-in-Time Verification Queries ──────────────────────────────
-- Run these in ClickHouse Play at http://localhost:8123/play
-- after running the test scenario below in PostgreSQL


-- ── TEST SCENARIO (run in PostgreSQL) ───────────────────────────────
-- Step 1: Note the time (T1) — policy 1 starts as unauthorized
-- Step 2: UPDATE policies SET status = 'authorized' WHERE policy_id = 1;
-- Step 3: Note the time (T2)
-- Step 4: UPDATE policies SET status = 'lapsed' WHERE policy_id = 1;
-- Step 5: Note the time (T3)
-- Step 6: Run dbt (cd dbt && dbt run)
-- Then run the queries below substituting T1, T2, T3


-- ── Query 1: Full history of policy 1 ───────────────────────────────
SELECT
  policy_id,
  status,
  premium,
  valid_from,
  valid_to
FROM marts.policy_history
WHERE policy_id = 1
ORDER BY valid_from;


-- ── Query 2: State of policy 1 at T1 (should be unauthorized) ───────
SELECT
  policy_id,
  status,
  premium,
  valid_from,
  valid_to
FROM marts.policy_history
WHERE policy_id  = 1
  AND valid_from <= '2026-07-02 08:00:00'   -- replace with T1
  AND valid_to   >  '2026-07-02 08:00:00';  -- replace with T1


-- ── Query 3: State of policy 1 at T2 (should be authorized) ─────────
SELECT
  policy_id,
  status,
  premium,
  valid_from,
  valid_to
FROM marts.policy_history
WHERE policy_id  = 1
  AND valid_from <= '2026-07-02 09:00:00'   -- replace with T2
  AND valid_to   >  '2026-07-02 09:00:00';  -- replace with T2


-- ── Query 4: State of policy 1 at T3 (should be lapsed) ─────────────
SELECT
  policy_id,
  status,
  premium,
  valid_from,
  valid_to
FROM marts.policy_history
WHERE policy_id  = 1
  AND valid_from <= '2026-07-02 10:00:00'   -- replace with T3
  AND valid_to   >  '2026-07-02 10:00:00';  -- replace with T3


-- ── Query 5: All policies with client details at a point in time ─────
SELECT
  p.policy_id,
  p.status,
  p.premium,
  c.name         AS client_name,
  c.email        AS client_email
FROM marts.policy_history  p
JOIN marts.client_history  c
  ON p.client_id   = c.client_id
  AND c.valid_from <= '2026-07-02 09:00:00'   -- replace with your date
  AND c.valid_to   >  '2026-07-02 09:00:00'
WHERE p.valid_from <= '2026-07-02 09:00:00'
  AND p.valid_to   >  '2026-07-02 09:00:00'
ORDER BY p.policy_id;


-- ── Query 6: Current state of all policies ───────────────────────────
SELECT
  policy_id,
  status,
  premium,
  valid_from
FROM marts.policy_history
WHERE valid_to = toDateTime('9999-12-31 00:00:00')
ORDER BY policy_id;
