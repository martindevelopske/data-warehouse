-- source: stg_gin_web_reports  pk: rpt_code
SELECT
  rpt_code,
  rpt_sys_code,
  rpt_name,
  rpt_description,
  rpt_applctn_level,
  rpt_active,
  rpt_sys_report,
  rpt_path,
  rpt_static_report,
  rpt_quote_document,
  rpt_traveller_document,
  rpt_certificate,
  rpt_autoemailed_document,
  rpt_autoemailed_document_order,
  rpt_qrcode_applicable,
  rpt_transaction_type,
  rpt_valuation_report,
  rpt_proposal_doc,
  rpt_file_name,
  rpt_risk_doc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_reports') }}
ORDER BY rpt_code, valid_from
