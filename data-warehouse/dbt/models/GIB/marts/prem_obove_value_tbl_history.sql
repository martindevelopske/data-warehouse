-- source: stg_prem_obove_value_tbl  pk: branch
SELECT
  branch,
  class,
  product,
  transaction_type,
  account_type,
  agent_short_desc,
  agent_name,
  transaction_date,
  policy_no,
  endos_no,
  dr_cr_no,
  name,
  client,
  wef,
  wet,
  client_type,
  currency,
  credit_note,
  cr_date,
  payment_mode,
  coinsurance,
  coinsurance_leader,
  coinsurance_total_si,
  coinsurance_total_prem,
  coinsurance_share,
  total_si,
  total_prem,
  comm_amt,
  net_prem,
  authorizer,
  authorize_date,
  make_ready_date,
  confirmed_by,
  pr_comm_endos_diff_amt,
  prem_tax_amt,
  other_duties,
  phfund,
  coin_fee_amt,
  vat_amt,
  tl,
  pr_endos_diff_amt,
  pr_sum_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY branch ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_prem_obove_value_tbl') }}
ORDER BY branch, valid_from
