-- source: stg_gin_clm_payment_modes  pk: cpm_code
SELECT
  cpm_code,
  cpm_sht_desc,
  cpm_desc,
  cpm_min_amt,
  cpm_max_amt,
  cpm_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_payment_modes') }}
ORDER BY cpm_code, valid_from
