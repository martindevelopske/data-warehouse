-- source: stg_gin_xol_premiums  pk: xp_code
SELECT
  xp_code,
  xp_fiscal_year,
  xp_prepared_by,
  xp_prepared_date,
  xp_authorized,
  xp_authorized_date,
  xp_authorized_by,
  xp_date,
  xp_xas_code,
  xp_payable_amt,
  xp_amount_paid,
  xp_os_amt,
  xp_cur_symbol,
  xp_cur_code,
  xp_prem_type,
  xp_xols_code,
  xp_mdp_added,
  xp_claim_no,
  xp_reinstated,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_premiums') }}
ORDER BY xp_code, valid_from
