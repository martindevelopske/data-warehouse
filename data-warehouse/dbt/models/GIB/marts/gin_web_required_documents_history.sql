-- source: stg_gin_web_required_documents  pk: rdoc_code
SELECT
  rdoc_code,
  rdoc_sht_desc,
  roc_desc,
  roc_mandatory,
  roc_scl_code,
  roc_transtype,
  roc_risk_doc,
  roc_covt_code,
  roc_clnt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rdoc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_required_documents') }}
ORDER BY rdoc_code, valid_from
