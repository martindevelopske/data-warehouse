-- source: stg_gin_fire_conloss_props  pk: fclp_code
SELECT
  fclp_code,
  fclp_business_type,
  fclp_bus_addr,
  fclp_bus_proces,
  fclp_auditor,
  fclp_auditor_addr,
  fclp_audit_freq,
  fclp_bus_period,
  fclp_comp_basis,
  fclp_building_owner,
  fclp_indemnity_prd,
  fclp_ipp_code,
  fclp_ipu_code,
  fclp_lighted_heated,
  fclp_premises_fire,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fclp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_conloss_props') }}
ORDER BY fclp_code, valid_from
