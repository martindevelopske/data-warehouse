-- source: stg_tqc_regions_bak  pk: reg_code
SELECT
  reg_code,
  reg_org_code,
  reg_sht_desc,
  reg_name,
  reg_wef,
  reg_wet,
  reg_agn_code,
  reg_post_level,
  reg_mngr_allowed,
  reg_overide_comm_earned,
  reg_brn_mngr_seq_no,
  reg_agn_seq_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY reg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_regions_bak') }}
ORDER BY reg_code, valid_from
