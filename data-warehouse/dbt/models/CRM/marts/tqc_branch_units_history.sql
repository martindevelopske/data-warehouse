-- source: stg_tqc_branch_units  pk: bru_code
SELECT
  bru_code,
  bru_brn_code,
  bru_sht_desc,
  bru_name,
  bru_supervisor,
  bru_status,
  bru_agn_code,
  bru_bra_code,
  bru_manager,
  bru_post_level,
  bru_mngr_allowed,
  bru_overide_comm_earned,
  bru_agn_seq_no,
  bru_unt_sht_desc_prefix,
  bru_compt_ov_on_own_buss,
  bru_pol_seq,
  bru_prop_seq,
  bru_pre_contract_agn_seq_no,
  bru_date_created,
  bru_man_prm_date,
  bru_agents_sequence_no,
  bru_teammanager_sequence_no,
  bru_agency_name,
  bru_man_dm_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bru_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_units') }}
ORDER BY bru_code, valid_from
