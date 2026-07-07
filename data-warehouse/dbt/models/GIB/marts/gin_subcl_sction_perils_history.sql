-- source: stg_gin_subcl_sction_perils  pk: sspr_code
SELECT
  sspr_code,
  sspr_scl_code,
  sspr_sect_code,
  sspr_sect_sht_desc,
  sspr_per_code,
  sspr_per_sht_desc,
  sspr_mandatory,
  sspr_peril_limit,
  sspr_peril_type,
  sspr_si_or_limit,
  sspr_sec_code,
  sspr_excess_type,
  sspr_excess,
  sspr_excess_min,
  sspr_excess_max,
  sspr_expire_on_claim,
  sspr_bind_type,
  sspr_bind_code,
  sspr_desc,
  sspr_claim_limit,
  sspr_person_limit,
  sspr_depreciation_pct,
  sspr_salvage_pct,
  sspr_totaled_prl,
  sspr_claim_excess_type,
  sspr_tl_excess_type,
  sspr_tl_excess,
  sspr_tl_excess_min,
  sspr_tl_excess_max,
  sspr_pl_excess_type,
  sspr_pl_excess,
  sspr_pl_excess_min,
  sspr_pl_excess_max,
  sspr_claim_excess_min,
  sspr_claim_excess_max,
  sspr_depend_loss_type,
  sspr_ttd_ben_pcts,
  sspr_max_claim_prd,
  sspr_max_clm_type,
  sspr_cla_code,
  sspr_per_type,
  sspr_sspr_code,
  sspr_excess_sect_code,
  sspr_peril_limit_scope,
  sspr_subcl_peril_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sspr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sction_perils') }}
ORDER BY sspr_code, valid_from
