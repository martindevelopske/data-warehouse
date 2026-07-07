-- source: stg_gin_treaty_setups  pk: rei_code
SELECT
  rei_code,
  rei_trt_code,
  rei_trt_sht_desc,
  rei_uw_year,
  rei_comm_rate,
  rei_limit,
  rei_cede_rate,
  rei_rate_type,
  rei_quake_limit,
  rei_profit_comm,
  rei_prem_portfolio,
  rei_loss_portfolio,
  rei_cash_loss,
  rei_wef_dt,
  rei_wet_dt,
  rei_retained_prem,
  rei_prem_resv_int,
  rei_mgt_fee,
  rei_cur_code,
  rei_cur_symbol,
  rei_security_values,
  rei_warranty,
  rei_information,
  rei_exclusions,
  rei_wording,
  rei_gen_conditions,
  rei_accounts,
  rei_as_code,
  rei_ta_code,
  rei_trs_code,
  rei_trs_sht_desc,
  rei_si_start_from,
  rei_minimum_eml,
  rei_prd_losses_carried_frd,
  rei_ri_prem_tax_rate,
  rei_ri_prem_tax_div_fact,
  rei_acc_no,
  rei_next_rei_code,
  rei_earthqke_comm_rate,
  rei_tax_interest,
  rei_local_forgn,
  rei_fi_cede_rate,
  rei_cur_rate,
  rei_losscftoexctinct,
  rei_prevyrlossbf_bal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rei_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_setups') }}
ORDER BY rei_code, valid_from
