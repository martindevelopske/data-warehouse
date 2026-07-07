-- source: stg_gin_crops_sch  pk: crp_code
SELECT
  crp_code,
  crp_ipu_code,
  crp_identification,
  crp_breed,
  crp_age,
  crp_sex,
  crp_market_value,
  crp_qr_code,
  crp_qsr_code,
  crp_average,
  crp_peril_covered,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_crops_sch') }}
ORDER BY crp_code, valid_from
