-- source: stg_gin_payment_desc  pk: pds_code
SELECT
  pds_code,
  pds_sht_desc,
  pds_desc,
  pds_applicable_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_payment_desc') }}
ORDER BY pds_code, valid_from
