-- source: stg_hte_gin_reqrd_documents  pk: rn_
SELECT
  rn_,
  rdoc_id,
  rdoc_organization_code,
  rdoc_valid_prd,
  rdoc_cert_doc,
  rdoc_clm_lop_doc,
  rdoc_clm_pay_doc,
  rdoc_desc,
  rdoc_en_doc,
  rdoc_mandtry,
  rdoc_nb_doc,
  rdoc_rn_doc,
  rdoc_sht_desc,
  rdoc_valid_prd_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_reqrd_documents') }}
ORDER BY rn_, valid_from
