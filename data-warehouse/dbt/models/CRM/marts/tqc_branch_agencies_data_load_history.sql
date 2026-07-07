-- source: stg_tqc_branch_agencies_data_load  pk: brad_brn_code
SELECT
  brad_brn_code,
  brad_sht_desc,
  brad_name,
  brad_status,
  brad_manager,
  brad_agn_code,
  brad_post_level,
  brad_mngr_allowed,
  brad_overide_comm_earned,
  brad_bru_mngr_seq_no,
  brad_agn_seq_no,
  brad_unt_sht_desc_prefix,
  brad_pol_seq,
  brad_prop_seq,
  brad_pre_contract_agn_seq_no,
  brad_compt_ov_on_own_buss,
  brad_brn_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brad_brn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_agencies_data_load') }}
ORDER BY brad_brn_code, valid_from
