-- source: stg_gin_bonds_mon_report  pk: br_code
SELECT
  br_code,
  br_policy_no,
  br_date,
  br_description,
  br_monitored_by,
  br_bm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY br_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bonds_mon_report') }}
ORDER BY br_code, valid_from
