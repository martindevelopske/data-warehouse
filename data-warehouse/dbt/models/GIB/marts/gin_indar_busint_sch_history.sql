-- source: stg_gin_indar_busint_sch  pk: gibs_code
SELECT
  gibs_code,
  gibs_ipu_code,
  gibs_item_no,
  gibs_desc,
  gibs_sum_insured,
  gibs_indemnity_prd,
  gibs_deductible,
  gibs_declared_val,
  gibs_qr_code,
  gibs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gibs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_indar_busint_sch') }}
ORDER BY gibs_code, valid_from
