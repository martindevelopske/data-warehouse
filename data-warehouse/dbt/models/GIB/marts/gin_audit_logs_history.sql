-- source: stg_gin_audit_logs  pk: audl_code
SELECT
  audl_code,
  audl_session_id,
  audl_username,
  audl_pol_batch_no,
  audl_claim_no,
  audl_pol_policy_no,
  audl_changes,
  audl_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY audl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_audit_logs') }}
ORDER BY audl_code, valid_from
