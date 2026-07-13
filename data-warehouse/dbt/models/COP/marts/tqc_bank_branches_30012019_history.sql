-- source: stg_tqc_bank_branches_30012019  pk: bbr_code
SELECT
  bbr_code,
  bbr_bnk_code,
  bbr_branch_name,
  bbr_remarks,
  bbr_sht_desc,
  bbr_ref_code,
  bbr_eft_supported,
  bbr_dd_supported,
  bbr_date_created,
  bbr_created_by,
  bbr_physical_addrs,
  bbr_postal_addrs,
  bbr_kba_code,
  bbr_bnkt_code,
  bbr_bnkt_sht_desc,
  bbr_email,
  bbr_person_name,
  bbr_person_email,
  bbr_person_cou_code,
  bbr_person_phone,
  bbr_ter_code,
  bbr_brn_code,
  bbr_parent_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bbr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_bank_branches_30012019') }}
ORDER BY bbr_code, valid_from
