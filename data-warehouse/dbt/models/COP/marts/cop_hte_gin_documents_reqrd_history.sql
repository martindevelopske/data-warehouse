-- source: stg_hte_gin_documents_reqrd  pk: rn_
SELECT
  rn_,
  docr_clp_code,
  docr_id,
  docr_mandtry,
  docr_cert_doc,
  docr_level,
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
FROM {{ ref('stg_cop_hte_gin_documents_reqrd') }}
ORDER BY rn_, valid_from
