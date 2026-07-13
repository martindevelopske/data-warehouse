-- source: stg_tqc_party_types  pk: pt_code
SELECT
  pt_code,
  pt_org_code,
  pt_type_name,
  pt_type_sht_desc,
  pt_type_visible,
  pt_type_level,
  pt_created_by,
  pt_created_date,
  pt_modified_by,
  pt_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_party_types') }}
ORDER BY pt_code, valid_from
