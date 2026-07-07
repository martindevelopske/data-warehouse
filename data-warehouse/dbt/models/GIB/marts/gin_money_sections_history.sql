-- source: stg_gin_money_sections  pk: gms_code
SELECT
  gms_code,
  gms_section,
  gms_section_desc,
  gms_value,
  gms_ipu_code,
  gms_itemno,
  gms_qr_code,
  gms_qsr_code,
  gms_limit_liability,
  gms_location,
  gsm_sum_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_money_sections') }}
ORDER BY gms_code, valid_from
