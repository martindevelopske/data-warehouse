-- source: stg_gin_reqrd_documents  pk: rdoc_id
SELECT
  rdoc_id,
  rdoc_sht_desc,
  rdoc_desc,
  rdoc_mandtry,
  rdoc_nb_doc,
  rdoc_en_doc,
  rdoc_rn_doc,
  rdoc_cert_doc,
  rdoc_clm_lop_doc,
  rdoc_clm_pay_doc,
  rdoc_valid_prd,
  rdoc_valid_prd_type,
  rdoc_date_submitted,
  rdoc_date_received,
  rdoc_ed_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rdoc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reqrd_documents') }}
ORDER BY rdoc_id, valid_from
