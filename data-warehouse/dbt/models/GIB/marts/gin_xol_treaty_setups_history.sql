-- source: stg_gin_xol_treaty_setups  pk: xols_code
SELECT
  xols_code,
  xols_min_deposit,
  xols_deductible_limit,
  xols_max_claim_limit,
  xols_loading_adj_factor,
  xols_min_adjst_factor,
  xols_max_adjst_factor,
  xols_cur_code,
  xols_cur_symbol,
  xols_xas_code,
  xols_xol_code,
  xols_layer,
  xols_accounts,
  xols_adj_rate,
  xols_gross_net_prem_inc,
  xols_incurred_loss,
  xols_rate,
  xols_mdp_gross_amt,
  xols_disc_amt,
  xols_no_reinstdone,
  xols_reinstat_amt,
  xols_cash_call,
  xols_max_freerein,
  xols_reinstat_change_amt,
  xols_disc_rate,
  xol_mdp_gross_amt,
  xols_xolvm_code,
  xols_max_no_reins,
  xols_max_reinst_limit,
  xols_xol_recovered_change,
  xols_exch_rate_type,
  xols_exch_rate,
  xols_reinstlimit_incl_free,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xols_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_treaty_setups') }}
ORDER BY xols_code, valid_from
