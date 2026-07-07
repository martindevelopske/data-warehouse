-- source: stg_hte_gin_dispatch_docs  pk: rn_
SELECT
  rn_,
  dd_code,
  dd_organization_code,
  dd_report_code,
  dd_version,
  dd_doc_lvl,
  dd_report_desc,
  dd_report_name,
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
FROM {{ ref('stg_hte_gin_dispatch_docs') }}
ORDER BY rn_, valid_from
