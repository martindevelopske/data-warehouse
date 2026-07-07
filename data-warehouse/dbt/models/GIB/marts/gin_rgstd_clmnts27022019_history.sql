-- source: stg_gin_rgstd_clmnts27022019  pk: reg_clmnt_date
SELECT
  reg_clmnt_date,
  reg_clmnt_amount,
  reg_cmb_claim_no,
  reg_cld_code,
  reg_clmt_code,
  reg_admissible_amt,
  reg_claim_status,
  reg_third_party,
  reg_balance,
  reg_ref_no,
  reg_case_no,
  reg_claim_reason,
  reg_div_status,
  reg_div_no,
  reg_comm_code,
  reg_payment_mode,
  reg_admit_liab_date,
  reg_admit_liability,
  reg_liability_admit_condtional,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY reg_clmnt_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rgstd_clmnts27022019') }}
ORDER BY reg_clmnt_date, valid_from
