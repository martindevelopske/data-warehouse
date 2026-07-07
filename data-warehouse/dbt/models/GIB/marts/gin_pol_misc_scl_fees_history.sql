-- source: stg_gin_pol_misc_scl_fees  pk: pmsf_code
SELECT
  pmsf_code,
  pmsf_pofe_code,
  pmsf_scl_code,
  pmsf_amount,
  pmsf_payable,
  pmsf_vatable,
  pmsf_vat_rate,
  pmsf_vat_amt,
  pmsf_whtx,
  pmsf_whtx_rate,
  pmsf_whtx_amt,
  pmsf_risk_wef_dt,
  pmsf_risk_wet_dt,
  pmsf_ipu_id,
  pmsf_ipu_code,
  pmsf_remarks,
  pmsf_vattowithhold_amnt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmsf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_misc_scl_fees') }}
ORDER BY pmsf_code, valid_from
