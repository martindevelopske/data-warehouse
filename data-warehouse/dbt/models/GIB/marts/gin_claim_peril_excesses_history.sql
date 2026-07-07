-- source: stg_gin_claim_peril_excesses  pk: cpe_code
SELECT
  cpe_code,
  cpe_clmp_code,
  cpe_ssex_code,
  cpe_excess_type,
  cpe_excess_limit,
  cpe_excess_rate,
  cpe_excess_amt,
  cpe_claim_excess,
  cpe_excess_change_amt,
  cpe_claim_excess_change_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_peril_excesses') }}
ORDER BY cpe_code, valid_from
