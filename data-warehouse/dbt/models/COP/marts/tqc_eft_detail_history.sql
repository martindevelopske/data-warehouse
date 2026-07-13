-- source: stg_tqc_eft_detail  pk: ed_code
SELECT
  ed_code,
  ed_eh_code,
  ed_cust_code,
  ed_cust_name,
  ed_bank_code,
  ed_acnt_no,
  ed_curr_code,
  ed_amount,
  ed_pay_dt,
  ed_remark,
  ed_per_no,
  ed_payee_address,
  ed_payee_address_2,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ed_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_eft_detail') }}
ORDER BY ed_code, valid_from
