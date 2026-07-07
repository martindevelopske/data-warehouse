-- source: stg_gin_policy_risk_ri_dtls_err  pk: prrd_code
SELECT
  prrd_code,
  prrd_ipu_code,
  prrd_idx,
  prrd_tran_no,
  prrd_wef,
  prrd_wet,
  prrd_current,
  prrd_comp_retention,
  prrd_avail_fulc_bal,
  prrd_gross_comp_retention,
  prrd_facre_amount,
  prrd_com_retention_rate,
  prrd_grp_si_risk_pct,
  prrd_grp_top_loc,
  prrd_grp_comp_gross_ret,
  prrd_grp_comp_net_ret,
  prrd_ri_prem,
  prrd_excess_pct,
  prrd_comp_net_rate,
  prrd_prorata_days,
  prrd_prev_facre_rate,
  prrd_refund_prem,
  prrd_prev_ret_rate,
  prrd_prev_net_rate,
  prrd_auth_dt,
  prrd_facre_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_risk_ri_dtls_err') }}
ORDER BY prrd_code, valid_from
