-- source: stg_hte_tqc_bank_branches  pk: rn_
SELECT
  rn_,
  bbr_bnk_code,
  bbr_brn_code,
  bbr_code,
  bbr_created_date,
  bbr_modified_date,
  bbr_person_cou_code,
  bbr_twn_code,
  bbr_branch_name,
  bbr_created_by,
  bbr_dd_supported,
  bbr_eft_supported,
  bbr_email,
  bbr_modified_by,
  bbr_person_email,
  bbr_person_name,
  bbr_person_phone,
  bbr_physical_addrs,
  bbr_postal_addrs,
  bbr_ref_code,
  bbr_sht_desc,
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
FROM {{ ref('stg_hte_tqc_bank_branches') }}
ORDER BY rn_, valid_from
