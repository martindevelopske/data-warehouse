-- source: stg_load_claim_perils  pk: reference_clm
SELECT
  reference_clm,
  prl_int_res,
  prl_paid_td,
  prl_rev_res,
  prl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY reference_clm ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_claim_perils') }}
ORDER BY reference_clm, valid_from
