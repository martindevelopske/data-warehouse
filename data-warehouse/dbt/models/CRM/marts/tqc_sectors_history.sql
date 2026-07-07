-- source: stg_tqc_sectors  pk: sec_code
SELECT
  sec_code,
  sec_sht_desc,
  sec_name,
  sec_created_by,
  sec_created_date,
  sec_modified_by,
  sec_modified_date,
  sec_wef_date,
  sec_wet_date,
  sec_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sectors') }}
ORDER BY sec_code, valid_from
