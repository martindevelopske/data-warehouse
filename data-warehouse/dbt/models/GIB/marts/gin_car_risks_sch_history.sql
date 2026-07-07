-- source: stg_gin_car_risks_sch  pk: gcrs_code
SELECT
  gcrs_code,
  gcrs_ipu_code,
  gcrs_risk,
  gcrs_indemnity_limit,
  gcrs_deductibles,
  gcrs_deductible,
  gcrs_itemno,
  gcrs_qr_code,
  gcrs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcrs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_risks_sch') }}
ORDER BY gcrs_code, valid_from
