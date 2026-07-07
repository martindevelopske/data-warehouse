-- source: stg_gin_web_failed_quotations  pk: quot_fail_code
SELECT
  quot_fail_code,
  quot_code,
  quot_fail_count,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quot_fail_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_failed_quotations') }}
ORDER BY quot_fail_code, valid_from
