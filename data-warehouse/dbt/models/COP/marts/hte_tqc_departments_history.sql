-- source: stg_hte_tqc_departments  pk: rn_
SELECT
  rn_,
  dep_code,
  dep_created_date,
  dep_modified_date,
  dep_org_code,
  dep_wef,
  dep_wet,
  dep_created_by,
  dep_modified_by,
  dep_name,
  dep_sht_desc,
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
FROM {{ ref('stg_hte_tqc_departments') }}
ORDER BY rn_, valid_from
