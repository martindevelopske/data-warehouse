-- source: stg_tqc_escalation_levels  pk: tqel_id
SELECT
  tqel_id,
  tqel_tqes_id,
  tqel_type,
  tqel_level_id,
  tqel_user_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqel_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_escalation_levels') }}
ORDER BY tqel_id, valid_from
