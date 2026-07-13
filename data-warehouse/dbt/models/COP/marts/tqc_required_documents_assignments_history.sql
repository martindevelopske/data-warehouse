-- source: stg_tqc_required_documents_assignments  pk: rdoca_code
SELECT
  rdoca_code,
  rdoca_account_sub_type,
  rdoca_account_sub_type_code,
  rdoca_account_type,
  rdoca_mandatory,
  rdoca_rdoc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rdoca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_required_documents_assignments') }}
ORDER BY rdoca_code, valid_from
