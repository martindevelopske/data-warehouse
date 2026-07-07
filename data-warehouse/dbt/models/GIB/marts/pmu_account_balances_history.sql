-- source: stg_pmu_account_balances  pk: mtran_no
SELECT
  mtran_no,
  mtran_date,
  mtran_ref_no,
  mtran_other_ref,
  mtran_tran_type,
  mtran_dc,
  mtran_control_acc,
  mtran_client_type,
  mtran_amount,
  mtran_balance,
  mtran_settlement,
  mtran_net_amt,
  mtran_client_polcy_no,
  mtran_posting_date,
  mtran_origin,
  mtran_cur_code,
  mtran_cur_symbol,
  mtran_cur_rate,
  mtran_client_code,
  mtran_authorised,
  mtran_btr_trans_code,
  code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pmu_account_balances') }}
ORDER BY mtran_no, valid_from
