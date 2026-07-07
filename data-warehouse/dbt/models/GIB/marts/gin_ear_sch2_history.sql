-- source: stg_gin_ear_sch2  pk: ges_code
SELECT
  ges_code,
  ges_ipu_code,
  ges_insured_items,
  ges_indemnity_limit,
  ges_deductibles,
  ges_item_no,
  ges_deductibles_yn,
  ges_qr_code,
  ges_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ges_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ear_sch2') }}
ORDER BY ges_code, valid_from
