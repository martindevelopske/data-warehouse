-- source: stg_tqc_departments  pk: dep_code
SELECT
  dep_code,
  dep_sht_desc,
  dep_name,
  dep_wef,
  dep_wet,
  dep_created_by,
  dep_created_date,
  dep_modified_by,
  dep_modified_date,
  dep_org_code,
  dep_supervisor_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dep_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_departments') }}
ORDER BY dep_code, valid_from
