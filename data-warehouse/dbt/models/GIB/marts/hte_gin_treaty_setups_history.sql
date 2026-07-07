-- source: stg_hte_gin_treaty_setups  pk: rn_
SELECT
  rn_,
  rei_as_code,
  rei_cash_loss,
  rei_cede_rate,
  rei_code,
  rei_comm_rate,
  rei_cur_code,
  rei_cur_rate,
  rei_earthqke_comm_rate,
  rei_fi_cede_rate,
  rei_limit,
  rei_loss_portfolio,
  rei_mgt_fee,
  rei_prd_losses_carried_frd,
  rei_prem_portfolio,
  rei_prem_resv_int,
  rei_profit_comm,
  rei_quake_limit,
  rei_retained_prem,
  rei_ri_prem_tax_div_fact,
  rei_ri_prem_tax_rate,
  rei_si_start_from,
  rei_ta_code,
  rei_tax_interest,
  rei_trs_code,
  rei_trt_code,
  rei_uw_year,
  rei_wef_dt,
  rei_wet_dt,
  rei_accounts,
  rei_cur_symbol,
  rei_local_forgn,
  rei_rate_type,
  rei_trs_sht_desc,
  rei_trt_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_treaty_setups') }}
ORDER BY rn_, valid_from
