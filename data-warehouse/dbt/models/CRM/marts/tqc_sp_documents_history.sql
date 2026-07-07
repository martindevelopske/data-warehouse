-- source: stg_tqc_sp_documents  pk: sdocr_code
SELECT
  sdocr_code,
  sdocr_rdoc_code,
  sdocr_clnt_code,
  sdocr_submited,
  sdocr_date_s,
  sdocr_ref_no,
  sdocr_rmrk,
  sdocr_user_receivd,
  sdocr_docid,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sdocr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sp_documents') }}
ORDER BY sdocr_code, valid_from
