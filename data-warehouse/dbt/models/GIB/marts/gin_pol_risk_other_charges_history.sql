-- source: stg_gin_pol_risk_other_charges  pk: prchg_code
SELECT
  prchg_code,
  prchg_pchg_code,
  prchg_ipu_code,
  prchg_created_by,
  prchg_amount,
  prchg_whtx_amt,
  prchg_net_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prchg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_risk_other_charges') }}
ORDER BY prchg_code, valid_from
