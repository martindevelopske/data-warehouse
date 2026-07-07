-- source: stg_gin_subcl_clausesx  pk: sbcl_cls_code
SELECT
  sbcl_cls_code,
  sbcl_cls_sht_desc,
  sbcl_scl_code,
  sbcl_cls_mandatory,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_clausesx') }}
ORDER BY sbcl_cls_code, valid_from
