-- source: stg_gin_eng_comp_risk_sch1  pk: ecr_code
SELECT
  ecr_code,
  ecr_ipu_code,
  ecr_item_no,
  ecr_insured_loc_items,
  ecr_deductibles,
  ecr_si_amt,
  ecr_qr_code,
  ecr_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ecr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_eng_comp_risk_sch1') }}
ORDER BY ecr_code, valid_from
