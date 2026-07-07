-- source: stg_bi_proposal_income_reporting  pk: num_row
SELECT
  num_row,
  pol_proposal_no,
  proposer,
  product,
  proposal_sign_date,
  total_amount,
  pol_code,
  prod_option,
  agent_name,
  prepared_by,
  pay_mode,
  agent_code,
  installment_prem,
  unit_manager,
  agency_manager,
  status,
  filter_dates,
  etl_load_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY num_row ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_bi_proposal_income_reporting') }}
ORDER BY num_row, valid_from
