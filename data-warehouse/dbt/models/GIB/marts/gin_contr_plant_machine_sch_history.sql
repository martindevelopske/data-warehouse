-- source: stg_gin_contr_plant_machine_sch  pk: cpm_code
SELECT
  cpm_code,
  cpm_ipu_code,
  cpm_item_no,
  cpm_qty,
  cpm_item_desc,
  cpm_yr_manufacture,
  cpm_deductible,
  cpm_sum_insured,
  cpm_deductibles_yn,
  cpm_qr_code,
  cpm_qsr_code,
  cpm_tpl,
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
FROM {{ ref('stg_gin_contr_plant_machine_sch') }}
ORDER BY cpm_code, valid_from
