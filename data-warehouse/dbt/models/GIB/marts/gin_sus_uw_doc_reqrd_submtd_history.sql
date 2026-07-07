-- source: stg_gin_sus_uw_doc_reqrd_submtd  pk: usdocr_code
SELECT
  usdocr_code,
  usdocr_sclrd_code,
  usdocr_ipu_code,
  usdocr_submited,
  usdocr_date_s,
  usdocr_ref_no,
  usdocr_rmrk,
  usdocr_user_receivd,
  usdocr_mandtry,
  usdocr_date,
  usdocr_docr_id,
  usdocr_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usdocr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sus_uw_doc_reqrd_submtd') }}
ORDER BY usdocr_code, valid_from
