-- source: stg_gin_security_doc_types  pk: sdt_code
SELECT
  sdt_code,
  sdt_sht_desc,
  sdt_desc,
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
FROM {{ ref('stg_gin_security_doc_types') }}
ORDER BY sdt_code, valid_from
