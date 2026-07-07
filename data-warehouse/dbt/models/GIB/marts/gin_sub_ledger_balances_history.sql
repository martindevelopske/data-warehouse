-- source: stg_gin_sub_ledger_balances  pk: sglb_code
SELECT
  sglb_code,
  sglb_client_code,
  sglb_control_acc,
  sglb_client_type,
  sglb_month,
  sglb_year,
  sglb_cur_code,
  sglb_open_bal,
  sglb_net_cr_amt,
  sglb_net_dr_amt,
  sglb_net_activity,
  sglb_closing_bal,
  sglb_balance,
  sglb_amount,
  sglb_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sglb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sub_ledger_balances') }}
ORDER BY sglb_code, valid_from
