-- source: stg_gin_car_sec3_sch  pk: gcss_code
SELECT
  gcss_code,
  gcss_ipu_code,
  gcss_item,
  gcss_indemnity_limit,
  gcss_deductibles,
  gcss_item_no,
  gcss_deductible_yn,
  gcss_qr_code,
  gcss_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_sec3_sch') }}
ORDER BY gcss_code, valid_from
