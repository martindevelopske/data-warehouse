-- source: stg_gin_tpll_sch_cft  pk: tpllcft_code
SELECT
  tpllcft_code,
  tpllcft_pol_batch_no,
  tpllcft_tpbi_amt,
  tpllcft_tppd_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpllcft_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tpll_sch_cft') }}
ORDER BY tpllcft_code, valid_from
