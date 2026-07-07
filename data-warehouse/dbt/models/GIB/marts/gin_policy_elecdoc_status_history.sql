-- source: stg_gin_policy_elecdoc_status  pk: gpes_code
SELECT
  gpes_code,
  gpes_pol_batch_no,
  gpes_dispatch_appl,
  gpes_prepared_by,
  gpes_prepared_date,
  gpes_docexcemp_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpes_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_elecdoc_status') }}
ORDER BY gpes_code, valid_from
