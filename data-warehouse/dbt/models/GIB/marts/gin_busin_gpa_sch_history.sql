-- source: stg_gin_busin_gpa_sch  pk: bgs_code
SELECT
  bgs_code,
  bgs_ipu_code,
  bgs_name,
  bgs_benefit_i,
  bgs_benefit_ii,
  bgs_benefit_iii,
  bgs_benefit_iv,
  bgs_benefit_v,
  bgs_age,
  bgs_itemo,
  bgs_qr_code,
  bgs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_gpa_sch') }}
ORDER BY bgs_code, valid_from
