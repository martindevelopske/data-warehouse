-- source: stg_gin_clm_doc_reqrd_submtd  pk: docrc_id
SELECT
  docrc_id,
  docrc_rdoc_id,
  docrc_cmb_claim_no,
  docrc_submited,
  docrc_date_s,
  docrc_ref_no,
  docrc_rmrk,
  docrc_user_receivd,
  docrc_docr_id,
  docrc_clmt_code,
  docrc_prepared_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY docrc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_doc_reqrd_submtd') }}
ORDER BY docrc_id, valid_from
