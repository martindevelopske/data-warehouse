-- source: stg_gin_trans_type  pk: trans_code
SELECT
  trans_code,
  trans_desc,
  trans_type,
  trans_category,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trans_type') }}
ORDER BY trans_code, valid_from
