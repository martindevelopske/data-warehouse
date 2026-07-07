-- source: stg_gin_sus_pol_active_risks  pk: polar_pol_batch_no
SELECT
  polar_pol_batch_no,
  polar_ipu_code,
  polar_prev_batch_no,
  polar_ipu_id,
  polar_pol_policy_no,
  polar_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polar_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sus_pol_active_risks') }}
ORDER BY polar_pol_batch_no, valid_from
