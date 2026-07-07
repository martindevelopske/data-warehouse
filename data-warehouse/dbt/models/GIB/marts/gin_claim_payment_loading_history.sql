-- source: stg_gin_claim_payment_loading  pk: clp_code
SELECT
  clp_code,
  clp_payee,
  clp_payment_amount,
  clp_ref_number,
  clp_uw_year,
  clp_pay_date,
  clp_pay_type,
  clp_branch,
  clp_bank_code,
  clp_account_number,
  clp_loaded,
  clp_remarks,
  clp_paymethod,
  clp_cbp_code,
  clp_cur_code,
  clp_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_payment_loading') }}
ORDER BY clp_code, valid_from
