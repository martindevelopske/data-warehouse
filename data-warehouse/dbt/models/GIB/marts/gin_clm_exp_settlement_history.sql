-- source: stg_gin_clm_exp_settlement  pk: clese_cpmt_code
SELECT
  clese_cpmt_code,
  clese_cmb_claim_no,
  clese_cra_code,
  clese_pay_amt,
  clese_pay_remarks,
  clese_apco_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clese_cpmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_exp_settlement') }}
ORDER BY clese_cpmt_code, valid_from
