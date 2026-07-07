-- source: stg_gin_pending_reasons  pk: gppr_code
SELECT
  gppr_code,
  gppr_desc,
  gppr_pol_batch_no,
  gppr_prfp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gppr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pending_reasons') }}
ORDER BY gppr_code, valid_from
