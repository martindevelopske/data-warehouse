-- source: stg_gin_holiday_insureds_sch  pk: his_code
SELECT
  his_code,
  his_ipu_code,
  his_insured_names,
  his_capital_si,
  his_qr_code,
  his_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY his_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_holiday_insureds_sch') }}
ORDER BY his_code, valid_from
