-- source: stg_gin_bonds_monitor  pk: bm_code
SELECT
  bm_code,
  bm_monitored_by,
  bm_monitored_from,
  bm_policy_no,
  bm_frequency,
  bm_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bonds_monitor') }}
ORDER BY bm_code, valid_from
