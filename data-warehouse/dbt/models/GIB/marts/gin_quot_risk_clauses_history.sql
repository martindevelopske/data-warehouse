-- source: stg_gin_quot_risk_clauses  pk: qrc_cls_code
SELECT
  qrc_cls_code,
  qrc_cls_sht_desc,
  qrc_quot_code,
  qrc_qr_code,
  qrc_clause,
  qrc_cls_editable,
  qrc_cls_type,
  qrc_cls_heading,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrc_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risk_clauses') }}
ORDER BY qrc_cls_code, valid_from
