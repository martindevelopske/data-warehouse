-- source: stg_tqc_occupations  pk: occ_code
SELECT
  occ_code,
  occ_sec_code,
  occ_sht_desc,
  occ_name,
  occ_fetched_from_aims,
  occ_created_by,
  occ_created_date,
  occ_modified_by,
  occ_modified_date,
  occ_wef_date,
  occ_wet_date,
  crt_org_code,
  occ_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY occ_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_occupations') }}
ORDER BY occ_code, valid_from
