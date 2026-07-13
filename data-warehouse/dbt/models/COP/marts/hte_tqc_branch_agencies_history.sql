-- source: stg_hte_tqc_branch_agencies  pk: rn_
SELECT
  rn_,
  bra_agn_code,
  bra_brn_code,
  bra_code,
  bra_pol_seq,
  bra_prop_seq,
  bra_agn_seq_no,
  bra_bru_mngr_seq_no,
  bra_manager,
  bra_mngr_allowed,
  bra_name,
  bra_overide_comm_earned,
  bra_post_level,
  bra_sht_desc,
  bra_status,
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
FROM {{ ref('stg_hte_tqc_branch_agencies') }}
ORDER BY rn_, valid_from
