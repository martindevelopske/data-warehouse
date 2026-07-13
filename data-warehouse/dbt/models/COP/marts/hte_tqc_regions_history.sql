-- source: stg_hte_tqc_regions  pk: rn_
SELECT
  rn_,
  reg_agn_code,
  reg_code,
  reg_created_date,
  reg_modified_date,
  reg_org_code,
  reg_pol_seq,
  reg_pre_contract_agn_seq_no,
  reg_prop_seq,
  reg_wef,
  reg_wet,
  reg_agn_seq_no,
  reg_brn_mngr_seq_no,
  reg_compt_ov_on_own_buss,
  reg_created_by,
  reg_mngr_allowed,
  reg_modified_by,
  reg_name,
  reg_overide_comm_earned,
  reg_post_level,
  reg_sht_desc,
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
FROM {{ ref('stg_hte_tqc_regions') }}
ORDER BY rn_, valid_from
