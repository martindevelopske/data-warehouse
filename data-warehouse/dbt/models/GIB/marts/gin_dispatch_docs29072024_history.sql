-- source: stg_gin_dispatch_docs29072024  pk: dd_code
SELECT
  dd_code,
  dd_doc_lvl,
  dd_report_name,
  dd_report_desc,
  dd_report_code,
  dd_intro_report_code,
  dd_dispatch_appl,
  dd_doc_header,
  dd_doc_footer,
  dd_global_header_appl,
  dd_global_footer_appl,
  dd_global_signature_appl,
  dd_doc_autosend,
  dd_company_stamp_appl,
  dd_msgt_code,
  dd_doc_type,
  dd_app_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dispatch_docs29072024') }}
ORDER BY dd_code, valid_from
