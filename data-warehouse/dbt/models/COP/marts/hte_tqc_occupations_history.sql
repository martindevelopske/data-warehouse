-- source: stg_hte_tqc_occupations  pk: rn_
SELECT
  rn_,
  crt_org_code,
  occ_code,
  occ_created_date,
  occ_modified_date,
  occ_wef_date,
  occ_wet_date,
  occ_created_by,
  occ_modified_by,
  occ_name,
  occ_sht_desc,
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
FROM {{ ref('stg_hte_tqc_occupations') }}
ORDER BY rn_, valid_from
