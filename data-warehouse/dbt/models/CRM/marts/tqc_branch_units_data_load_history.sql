-- source: stg_tqc_branch_units_data_load  pk: brud_sht_desc
SELECT
  brud_sht_desc,
  brud_name,
  brud_agency_code,
  brud_agency_name,
  brud_agency_sht_desc,
  brud_supervisor,
  brud_status,
  brud_agn_code,
  brud_manager,
  brud_post_level,
  brud_mngr_allowed,
  brud_overide_comm_earned,
  brud_agn_seq_no,
  brud_unt_sht_desc_prefix,
  brud_compt_ov_on_own_buss,
  brud_pol_seq,
  brud_prop_seq,
  brud_pre_contract_agn_seq_no,
  brud_date_created,
  brud_man_prm_date,
  brud_agents_sequence_no,
  brud_teammanager_sequence_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brud_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_units_data_load') }}
ORDER BY brud_sht_desc, valid_from
