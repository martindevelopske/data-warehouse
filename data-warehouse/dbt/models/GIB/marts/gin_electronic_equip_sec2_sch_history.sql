-- source: stg_gin_electronic_equip_sec2_sch  pk: geess_code
SELECT
  geess_code,
  geess_ipu_code,
  geess_insured_item,
  geess_sum_insured,
  geess_deductible,
  geess_min_deductible,
  geess_deductible_yn,
  geess_item_no,
  geess_itemno,
  geess_qr_code,
  geess_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY geess_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_equip_sec2_sch') }}
ORDER BY geess_code, valid_from
