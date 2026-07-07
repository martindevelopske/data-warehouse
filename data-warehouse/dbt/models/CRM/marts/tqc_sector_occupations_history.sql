-- source: stg_tqc_sector_occupations  pk: occ_code
SELECT
  occ_code,
  occ_sec_code,
  occ_sec_created_by,
  occ_sec_created_date,
  occ_sec_modified_by,
  occ_sec_modified_date,
  occ_sec_wef_date,
  occ_sec_wet_date,
  sec_org_code,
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
FROM {{ ref('stg_tqc_sector_occupations') }}
ORDER BY occ_code, valid_from
