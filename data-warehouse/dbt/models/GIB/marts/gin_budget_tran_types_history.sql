-- source: stg_gin_budget_tran_types  pk: gbtt_tran_type
SELECT
  gbtt_tran_type,
  gbtt_tran_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gbtt_tran_type ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_budget_tran_types') }}
ORDER BY gbtt_tran_type, valid_from
