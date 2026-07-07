-- source: stg_gin_dispatch_docs_mapping  pk: ddm_code
SELECT
  ddm_code,
  ddm_dd_code,
  ddm_pol_batch_no,
  ddm_done_by,
  ddm_done_date,
  ddm_geds_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dispatch_docs_mapping') }}
ORDER BY ddm_code, valid_from
