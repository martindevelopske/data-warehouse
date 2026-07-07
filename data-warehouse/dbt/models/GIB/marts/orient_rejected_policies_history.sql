-- source: stg_orient_rejected_policies  pk: orient_current_polic
SELECT
  orient_current_polic,
  orient_from,
  orient_to,
  orient_new_policy_nu,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY orient_current_polic ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_orient_rejected_policies') }}
ORDER BY orient_current_polic, valid_from
