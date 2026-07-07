-- source: stg_gin_bndr_excl_temp_sects03042023  pk: bets_code
SELECT
  bets_code,
  bets_bind_code,
  bets_covt_code,
  bets_sect_code,
  bets_excl_tmp_col,
  bets_scl_code,
  bets_zero_limit_allowed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bets_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bndr_excl_temp_sects03042023') }}
ORDER BY bets_code, valid_from
