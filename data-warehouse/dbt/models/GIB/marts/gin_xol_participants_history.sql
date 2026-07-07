-- source: stg_gin_xol_participants  pk: xolp_code
SELECT
  xolp_code,
  xolp_agnt_agent_code,
  xolp_agnt_sht_desc,
  xolp_xols_code,
  xolp_rate,
  xolp_taxable,
  xolp_rein_taxable,
  xolp_gl_account,
  xolp_xas_code,
  xolp_part_type,
  xolp_br_agn_sht_desc,
  xolp_br_agn_code,
  xolp_cpm_mode,
  xolp_rein_taxrate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_participants') }}
ORDER BY xolp_code, valid_from
