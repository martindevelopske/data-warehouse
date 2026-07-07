-- source: stg_cfc_pa_dd_bo_unloaded  pk: policy
SELECT
  policy,
  receipt_date,
  receipt_no,
  amt,
  remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_pa_dd_bo_unloaded') }}
ORDER BY policy, valid_from
