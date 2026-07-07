-- source: stg_gin_policy_end_remarks_specs  pk: polensp_code
SELECT
  polensp_code,
  polensp_pol_batch_no,
  polensp_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polensp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_end_remarks_specs') }}
ORDER BY polensp_code, valid_from
