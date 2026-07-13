-- source: stg_tqc_client_documents  pk: cdocr_code
SELECT
  cdocr_code,
  cdocr_rdoc_code,
  cdocr_clnt_code,
  cdocr_submited,
  cdocr_date_s,
  cdocr_ref_no,
  cdocr_rmrk,
  cdocr_user_receivd,
  cdocr_docid,
  cdoc_docid,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdocr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_documents') }}
ORDER BY cdocr_code, valid_from
