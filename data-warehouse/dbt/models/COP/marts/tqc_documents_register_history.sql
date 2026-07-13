-- source: stg_tqc_documents_register  pk: docr_id
SELECT
  docr_id,
  docr_doc_name,
  docr_doc_url,
  docr_doc_author,
  docr_doc_desc,
  docr_clnt_code,
  docr_pol_policy_no,
  docr_claim_no,
  docr_quot_code,
  docr_level,
  docr_sys_code,
  docr_pol_batch_no,
  docr_date_created,
  docr_agn_code,
  docr_dispatched,
  docr_dispatch_dt,
  docr_dispatchable,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY docr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_documents_register') }}
ORDER BY docr_id, valid_from
