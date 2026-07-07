-- source: stg_gin_misc_fee_types  pk: mfee_code
SELECT
  mfee_code,
  mfee_desc,
  mfee_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mfee_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_misc_fee_types') }}
ORDER BY mfee_code, valid_from
