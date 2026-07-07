-- source: stg_hte_tqc_branch_units  pk: rn_
SELECT
  rn_,
  bru_agn_code,
  bru_bra_code,
  bru_brn_code,
  bru_code,
  bru_prop_seq,
  bru_agency_name,
  bru_agn_seq_no,
  bru_manager,
  bru_mngr_allowed,
  bru_name,
  bru_overide_comm_earned,
  bru_pol_seq,
  bru_post_level,
  bru_sht_desc,
  bru_status,
  bru_supervisor,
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
FROM {{ ref('stg_hte_tqc_branch_units') }}
ORDER BY rn_, valid_from
