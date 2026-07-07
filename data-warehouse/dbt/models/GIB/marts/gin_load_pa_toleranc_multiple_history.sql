-- source: stg_gin_load_pa_toleranc_multiple  pk: no_of_rcpt_rvd
SELECT
  no_of_rcpt_rvd,
  pol_batch_no,
  pol_policy_no,
  rcpt_amt,
  uwyr,
  expected_amt,
  diff,
  tolerance,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY no_of_rcpt_rvd ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_load_pa_toleranc_multiple') }}
ORDER BY no_of_rcpt_rvd, valid_from
