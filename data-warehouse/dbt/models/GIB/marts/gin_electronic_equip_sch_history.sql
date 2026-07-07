-- source: stg_gin_electronic_equip_sch  pk: gees_code
SELECT
  gees_code,
  gees_ipu_code,
  gees_item,
  gees_qty,
  gees_equip_desc,
  gees_deductible,
  gees_sum_insured,
  gees_deductible_yn,
  gees_qr_code,
  gees_qsr_code,
  gees_item_serial,
  gees_manufacture_year,
  gees_no,
  gees_replacement_val,
  gees_excess,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gees_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_equip_sch') }}
ORDER BY gees_code, valid_from
