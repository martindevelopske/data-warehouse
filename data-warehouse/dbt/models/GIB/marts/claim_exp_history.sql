-- source: stg_claim_exp  pk: pr_no
SELECT
  pr_no,
  pr_code,
  pr_policy_no,
  pr_prem_year,
  pr_premium,
  pr_claim_paid,
  pr_claims_os,
  pr_claims_recovered,
  pr_os_ratio,
  pr_paid_ratio,
  pr_brn_code,
  pr_agn_code,
  pr_prp_code,
  pr_pro_code,
  pr_prop_prp,
  pr_comm_amt,
  pr_man_exp,
  pr_net_prem,
  pr_total_clms,
  pr_wef_dt,
  pr_wet_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pr_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claim_exp') }}
ORDER BY pr_no, valid_from
