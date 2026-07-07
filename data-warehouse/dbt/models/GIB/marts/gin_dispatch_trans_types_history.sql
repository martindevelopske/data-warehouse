-- source: stg_gin_dispatch_trans_types  pk: dtr_code
SELECT
  dtr_code,
  dtr_trans_code,
  dtr_dd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dtr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dispatch_trans_types') }}
ORDER BY dtr_code, valid_from
