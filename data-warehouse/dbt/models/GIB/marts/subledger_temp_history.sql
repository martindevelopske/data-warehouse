-- source: stg_subledger_temp  pk: month1
SELECT
  month1,
  year1,
  mtran_control_acc,
  account_type,
  mtran_client_code,
  open_bal,
  net_cr_amt,
  net_dr_amt,
  net_activity,
  closing_bal,
  closing_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY month1 ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_subledger_temp') }}
ORDER BY month1, valid_from
