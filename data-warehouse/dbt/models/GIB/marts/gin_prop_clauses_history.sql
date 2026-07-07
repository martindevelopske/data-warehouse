-- source: stg_gin_prop_clauses  pk: pclu_sbcl_cls_code
SELECT
  pclu_sbcl_cls_code,
  pclu_cls_sht_desc,
  pclu_sbcl_scl_code,
  pclu_alp_proposal_no,
  pclu_ipp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pclu_sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prop_clauses') }}
ORDER BY pclu_sbcl_cls_code, valid_from
