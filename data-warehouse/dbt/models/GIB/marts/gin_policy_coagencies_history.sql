-- source: stg_gin_policy_coagencies  pk: coagn_code
SELECT
  coagn_code,
  coagn_agn_code,
  coagn_pct,
  coagn_pol_batch_no,
  coagn_comm_amt,
  coagn_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coagn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_coagencies') }}
ORDER BY coagn_code, valid_from
