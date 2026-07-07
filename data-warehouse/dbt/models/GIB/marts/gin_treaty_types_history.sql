-- source: stg_gin_treaty_types  pk: trt_code
SELECT
  trt_code,
  trt_sht_desc,
  trt_desc,
  trt_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_types') }}
ORDER BY trt_code, valid_from
