-- source: stg_policies  pk: policy_id
SELECT
  policy_id,
  client_id,
  status,
  premium,
  effective_date,
  created_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_policies') }}
ORDER BY policy_id, valid_from
