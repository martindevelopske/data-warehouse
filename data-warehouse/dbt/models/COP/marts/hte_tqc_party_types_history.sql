-- source: stg_hte_tqc_party_types  pk: rn_
SELECT
  rn_,
  pt_code,
  pt_created_date,
  pt_modified_date,
  pt_org_code,
  pt_type_level,
  pt_created_by,
  pt_modified_by,
  pt_type_name,
  pt_type_sht_desc,
  pt_type_visible,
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
FROM {{ ref('stg_hte_tqc_party_types') }}
ORDER BY rn_, valid_from
