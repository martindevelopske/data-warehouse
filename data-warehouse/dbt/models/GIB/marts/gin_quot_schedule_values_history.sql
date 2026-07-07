-- source: stg_gin_quot_schedule_values  pk: schqv_code
SELECT
  schqv_code,
  schqv_schv_code,
  schqv_qp_code,
  schqv_value,
  schqv_narration,
  schqv_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY schqv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_schedule_values') }}
ORDER BY schqv_code, valid_from
