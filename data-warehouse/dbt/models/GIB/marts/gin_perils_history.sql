-- source: stg_gin_perils  pk: per_code
SELECT
  per_code,
  per_sht_desc,
  per_desc,
  per_full_desc,
  per_payment_type,
  per_wet,
  per_wef,
  per_peril_type,
  per_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY per_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_perils') }}
ORDER BY per_code, valid_from
