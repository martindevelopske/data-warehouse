-- source: stg_tqc_bank_branches_branches  pk: bbb_code
SELECT
  bbb_code,
  bbb_brn_code,
  bbb_brn_sht_desc,
  bbb_brn_reg_code,
  bbb_brn_name,
  bbb_brn_phy_addrs,
  bbb_bbr_code,
  bbb_bbr_bnk_code,
  bbb_bbr_branch_name,
  bbb_bbr_sht_desc,
  bbb_bbr_physical_addrs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bbb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_bank_branches_branches') }}
ORDER BY bbb_code, valid_from
