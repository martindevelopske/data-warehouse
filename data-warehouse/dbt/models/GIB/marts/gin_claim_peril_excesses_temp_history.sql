-- source: stg_gin_claim_peril_excesses_temp  pk: cpet_code
SELECT
  cpet_code,
  cpet_cpt_code,
  cpet_ssex_code,
  cpet_excess_type,
  cpet_excess_limit,
  cpet_excess_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpet_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_peril_excesses_temp') }}
ORDER BY cpet_code, valid_from
