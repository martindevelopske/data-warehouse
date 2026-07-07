-- source: stg_gin_electronic_trans_types  pk: etr_trans_code
SELECT
  etr_trans_code,
  etr_trans_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY etr_trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_trans_types') }}
ORDER BY etr_trans_code, valid_from
