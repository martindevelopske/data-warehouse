-- source: stg_ik_pa_posted  pk: pol_policy_no
SELECT
  pol_policy_no,
  pol_old_policy_no,
  pol_current_status,
  cfcno,
  pol_batchno,
  pol_auth_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_pa_posted') }}
ORDER BY pol_policy_no, valid_from
