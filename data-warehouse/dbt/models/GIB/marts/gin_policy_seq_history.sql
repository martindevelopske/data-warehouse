-- source: stg_gin_policy_seq  pk: pseq_pol_prefix
SELECT
  pseq_pol_prefix,
  pseq_brn_code,
  pseq_uwyr,
  pseq_pol_seq,
  pseq_clm_seq,
  pseq_end_seq,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pseq_pol_prefix ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_seq') }}
ORDER BY pseq_pol_prefix, valid_from
