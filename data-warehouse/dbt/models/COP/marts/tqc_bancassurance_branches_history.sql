-- source: stg_tqc_bancassurance_branches  pk: bbb_code
SELECT
  bbb_code,
  bbb_bbr_code,
  bbb_branch_name,
  bbb_remarks,
  bbb_sht_desc,
  bbb_date_created,
  bbb_created_by,
  bbb_physical_addrs,
  bbb_postal_addrs,
  bbb_kba_code,
  bbb_bnkt_code,
  bbb_bnkt_sht_desc,
  bbb_email,
  bbb_person_name,
  bbb_person_email,
  bbb_person_cou_code,
  bbb_person_phone,
  bbb_ter_code,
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
FROM {{ ref('stg_tqc_bancassurance_branches') }}
ORDER BY bbb_code, valid_from
