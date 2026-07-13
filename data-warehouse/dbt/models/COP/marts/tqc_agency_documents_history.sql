-- source: stg_tqc_agency_documents  pk: adocr_code
SELECT
  adocr_code,
  adocr_rdoc_code,
  adocr_agn_code,
  adocr_submited,
  adocr_date_s,
  adocr_ref_no,
  adocr_rmrk,
  adocr_user_receivd,
  adocr_docid,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY adocr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_documents') }}
ORDER BY adocr_code, valid_from
