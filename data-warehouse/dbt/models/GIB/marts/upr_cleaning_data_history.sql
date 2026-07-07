-- source: stg_upr_cleaning_data  pk: no
SELECT
  no,
  ty,
  pr_pol_batch_no,
  rskrg_ipu_code,
  pr_pol_policy_no,
  pr_pol_ren_endos_no,
  pr_wef_dt,
  pr_wet_dt,
  pr_transaction_date,
  pr_policy_cover_from,
  pr_policy_cover_to,
  rskrg_risk_cover_from,
  rskrg_risk_cover_to,
  difmonth,
  newcoverfrom,
  newcoverto,
  ipu_wef,
  ipu_wet,
  ipu_eff_wef,
  ipu_eff_wet,
  cleaned,
  toclean,
  pdt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_upr_cleaning_data') }}
ORDER BY no, valid_from
