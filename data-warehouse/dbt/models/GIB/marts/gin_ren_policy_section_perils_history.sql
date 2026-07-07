-- source: stg_gin_ren_policy_section_perils  pk: pspr_code
SELECT
  pspr_code,
  pspr_sspr_code,
  pspr_pol_batch_no,
  pspr_scl_code,
  pspr_sect_code,
  pspr_sect_sht_desc,
  pspr_per_code,
  pspr_per_sht_desc,
  pspr_mandatory,
  pspr_peril_limit,
  pspr_peril_type,
  pspr_si_or_limit,
  pspr_sec_code,
  pspr_excess_type,
  pspr_excess,
  pspr_excess_min,
  pspr_excess_max,
  pspr_expire_on_claim,
  pspr_bind_code,
  pspr_person_limit,
  pspr_claim_limit,
  pspr_desc,
  pspr_bind_type,
  pspr_salvage_pct,
  pspr_depreciation_pct,
  pspr_tl_excess_type,
  pspr_tl_excess,
  pspr_tl_excess_min,
  pspr_tl_excess_max,
  pspr_pl_excess_type,
  pspr_pl_excess,
  pspr_pl_excess_min,
  pspr_pl_excess_max,
  pspr_claim_excess_min,
  pspr_claim_excess_max,
  pspr_depend_loss_type,
  pspr_claim_excess_type,
  pspr_ttd_ben_pcts,
  pspr_ssprm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pspr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_policy_section_perils') }}
ORDER BY pspr_code, valid_from
