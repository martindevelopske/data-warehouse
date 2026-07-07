-- source: stg_gin_binder_subcl_clauses  pk: bsccl_code
SELECT
  bsccl_code,
  bsccl_cls_code,
  bsccl_cls_sht_desc,
  bsccl_bind_code,
  bsccl_scl_code,
  bsccl_cls_heading,
  bsccl_cls_mandatory,
  bsccl_wording,
  bsccl_web_ordering,
  bsccl_cls_wording,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bsccl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_binder_subcl_clauses') }}
ORDER BY bsccl_code, valid_from
