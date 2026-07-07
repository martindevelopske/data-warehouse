-- source: stg_gin_uploaded_dms_documents  pk: udd_code
SELECT
  udd_code,
  udd_doc_id,
  udd_date,
  udd_trans_no,
  udd_ed_code,
  udd_pol_batch_no,
  udd_pol_policy_no,
  udd_claim_no,
  udd_clnt_code,
  udd_uploaded_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY udd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_uploaded_dms_documents') }}
ORDER BY udd_code, valid_from
