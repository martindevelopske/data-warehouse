-- source: stg_gin_optimization  pk: opt_id
SELECT
  opt_id,
  opt_policy_no,
  opt_batch_no,
  opt_endr_no,
  opt_clm_no,
  opt_duration,
  opt_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY opt_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_optimization') }}
ORDER BY opt_id, valid_from
