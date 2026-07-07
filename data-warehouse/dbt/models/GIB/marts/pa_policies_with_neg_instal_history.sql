-- source: stg_pa_policies_with_neg_instal  pk: prm_code
SELECT
  prm_code,
  prm_amt,
  amount,
  pri_endos_pol_batch_no,
  prm_pol_batch_no,
  prm_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pa_policies_with_neg_instal') }}
ORDER BY prm_code, valid_from
