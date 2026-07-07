-- source: stg_tqc_required_documents  pk: rdoc_code
SELECT
  rdoc_code,
  rdoc_sht_desc,
  roc_desc,
  roc_mandatory,
  roc_date_added,
  roc_exempted,
  roc_account_type,
  rdoc_org_code,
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
FROM {{ ref('stg_tqc_required_documents') }}
ORDER BY rdoc_code, valid_from
