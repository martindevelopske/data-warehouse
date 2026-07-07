-- source: stg_gin_clm_perils_temp  pk: cpt_code
SELECT
  cpt_code,
  cpt_peril_code,
  cpt_peril_amt,
  cpt_grp_code,
  cpt_clmp_code,
  cpt_peril_level,
  cpt_peril,
  cpt_peril_estmate,
  cpt_third_party,
  cpt_cld_code,
  cpt_div_no,
  cpt_excess_amt,
  cpt_excess_allowed,
  cpt_rein_amt,
  cpt_salvage_amt,
  cpt_communication_mode,
  cpt_payment_mode,
  cpt_prp_code,
  cpt_main_peril_code,
  cpt_peril_rate,
  cpt_liability_addmission,
  cpt_liab_addm_date,
  cpt_liab_condition,
  cpt_recovered,
  cpt_recover_date,
  cpt_condition,
  cpt_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_perils_temp') }}
ORDER BY cpt_code, valid_from
