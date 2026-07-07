-- source: stg_gin_tpll_sch  pk: tpll_code
SELECT
  tpll_code,
  tpll_pol_batch_no,
  tpll_tpbi_amt,
  tpll_tppd_amt,
  tpll_polin_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpll_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tpll_sch') }}
ORDER BY tpll_code, valid_from
