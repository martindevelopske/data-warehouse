-- source: stg_gin_indar_matdmg_sch  pk: gims_code
SELECT
  gims_code,
  gims_ipu_code,
  gims_item_no,
  gims_desc,
  gims_sum_insured,
  gims_deductible,
  gims_other_deductible,
  gims_declared_val,
  gims_qr_code,
  gims_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gims_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_indar_matdmg_sch') }}
ORDER BY gims_code, valid_from
