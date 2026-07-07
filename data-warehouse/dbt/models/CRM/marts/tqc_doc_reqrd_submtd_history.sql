-- source: stg_tqc_doc_reqrd_submtd  pk: tqdocr_code
SELECT
  tqdocr_code,
  tqdocr_docr_code,
  tqdocr_clnt_code,
  tqdocr_submited,
  tqdocr_date_s,
  tqdocr_ref_no,
  tqdocr_rmrk,
  tqdocr_user_receivd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqdocr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_doc_reqrd_submtd') }}
ORDER BY tqdocr_code, valid_from
