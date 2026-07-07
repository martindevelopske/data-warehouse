-- source: stg_tqc_sys_doc_types  pk: sdt_code
SELECT
  sdt_code,
  sdt_content_name,
  sdt_content_desc,
  sdt_content_type,
  sdt_type_mapping,
  sdt_content_mapping,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_doc_types') }}
ORDER BY sdt_code, valid_from
