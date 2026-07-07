-- source: stg_hte_gin_commissions  pk: rn_
SELECT
  rn_,
  comm_act_code,
  comm_application_lvl,
  comm_bind_code,
  comm_code,
  comm_division_factor,
  comm_organization_code,
  comm_range_from,
  comm_range_to,
  comm_scl_code,
  comm_term_from,
  comm_term_to,
  comm_wef,
  comm_wet,
  comm_comm_rate,
  comm_comm_rn_rate,
  comm_retainer_rate,
  comm_version,
  comm_agnt_type_sht_desc,
  comm_rate_desc,
  comm_rate_type,
  comm_retainer_desc,
  comm_tl_lvl_code,
  comm_trans_code,
  comm_trnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_commissions') }}
ORDER BY rn_, valid_from
