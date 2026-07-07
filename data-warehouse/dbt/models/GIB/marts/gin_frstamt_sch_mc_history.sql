-- source: stg_gin_frstamt_sch_mc  pk: frstamtmc_code
SELECT
  frstamtmc_code,
  frstamtmc_pol_batch_no,
  frstamtmc_od_amt,
  frstamtmc_tft_amt,
  frstamtmc_dryn_amt,
  frstamtmc_drlcn_amt,
  frstamtmc_vlnty_amt,
  frstamtmc_cmplsry_amt,
  frstamtmc_polin_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamtmc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_mc') }}
ORDER BY frstamtmc_code, valid_from
