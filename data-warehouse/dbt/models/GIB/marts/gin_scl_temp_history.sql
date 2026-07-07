-- source: stg_gin_scl_temp  pk: sqt_code
SELECT
  sqt_code,
  sqt_scl_code,
  sqt_scl_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sqt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scl_temp') }}
ORDER BY sqt_code, valid_from
