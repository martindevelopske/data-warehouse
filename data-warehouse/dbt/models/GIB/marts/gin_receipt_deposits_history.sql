-- source: stg_gin_receipt_deposits  pk: rde_code
SELECT
  rde_code,
  rde_pol_policy_no,
  rde_clnt_code,
  rde_drcr,
  rde_amount,
  rde_allocated_amt,
  rde_balance,
  rde_received_from,
  rde_captured_by,
  rde_captured_date,
  rde_remarks,
  rde_rct_no,
  rde_brh_code,
  rde_ggt_trans_no,
  rde_date,
  rde_receipt_no,
  rde_tran_type,
  rde_cancelled,
  rde_cancel_dt,
  rde_cancel_by,
  rde_cur_code,
  rde_cur_rate,
  rde_comm_inclusive,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rde_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_receipt_deposits') }}
ORDER BY rde_code, valid_from
