-- source: stg_gin_schedule_mapping  pk: ipu_code
SELECT
  ipu_code,
  web_ipu_code,
  pol_batch_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_schedule_mapping') }}
ORDER BY ipu_code, valid_from
