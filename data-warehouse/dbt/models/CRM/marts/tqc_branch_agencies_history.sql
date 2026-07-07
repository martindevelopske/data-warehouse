-- source: stg_tqc_branch_agencies  pk: bra_code
SELECT
  bra_code,
  bra_brn_code,
  bra_sht_desc,
  bra_name,
  bra_status,
  bra_manager,
  bra_agn_code,
  bra_post_level,
  bra_mngr_allowed,
  bra_overide_comm_earned,
  bra_bru_mngr_seq_no,
  bra_agn_seq_no,
  bra_unt_sht_desc_prefix,
  bra_pol_seq,
  bra_prop_seq,
  bra_pre_contract_agn_seq_no,
  bra_compt_ov_on_own_buss,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bra_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_agencies') }}
ORDER BY bra_code, valid_from
