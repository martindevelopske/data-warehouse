-- source: stg_gin_tpll_sch_mc  pk: tpllmc_code
SELECT
  tpllmc_code,
  tpllmc_pol_batch_no,
  tpllmc_tpbi_amt,
  tpllmc_tppd_amt,
  tpllmc_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpllmc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tpll_sch_mc') }}
ORDER BY tpllmc_code, valid_from
