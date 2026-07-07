-- source: stg_gin_ren_pol_risk_sect_perils  pk: prspr_code
SELECT
  prspr_code,
  prspr_pol_batch_no,
  prspr_ipu_code,
  prspr_scl_code,
  prspr_sect_code,
  prspr_sect_sht_desc,
  prspr_per_code,
  prspr_per_sht_desc,
  prspr_mandatory,
  prspr_peril_limit,
  prspr_peril_type,
  prspr_si_or_limit,
  prspr_sec_code,
  prspr_excess_type,
  prspr_excess,
  prspr_excess_min,
  prspr_excess_max,
  prspr_expire_on_claim,
  prspr_bind_code,
  prspr_person_limit,
  prspr_claim_limit,
  prspr_desc,
  prspr_bind_type,
  prspr_sspr_code,
  prspr_tl_excess_type,
  prspr_tl_excess,
  prspr_tl_excess_min,
  prspr_tl_excess_max,
  prspr_pl_excess_type,
  prspr_pl_excess,
  prspr_pl_excess_min,
  prspr_pl_excess_max,
  prspr_depreciation_pct,
  prspr_salvage_pct,
  prspr_claim_excess_type,
  prspr_claim_excess_min,
  prspr_claim_excess_max,
  prspr_depend_loss_type,
  prspr_ttd_ben_pcts,
  prspr_ssprm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prspr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_pol_risk_sect_perils') }}
ORDER BY prspr_code, valid_from
