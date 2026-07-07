-- source: stg_gin_ear_sch  pk: ear_code
SELECT
  ear_code,
  ear_ipu_code,
  ear_item,
  ear_sum_insured,
  ear_deductible,
  ear_item_no,
  ear_deductible_yn,
  ear_qr_code,
  ear_qsr_code,
  ear_ded_item,
  ear_indemnity_limit,
  ear_manufacture_year,
  ear_site,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ear_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ear_sch') }}
ORDER BY ear_code, valid_from
