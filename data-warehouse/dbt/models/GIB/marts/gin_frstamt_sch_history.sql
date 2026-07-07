-- source: stg_gin_frstamt_sch  pk: frstamt_code
SELECT
  frstamt_code,
  frstamt_pol_batch_no,
  frstamt_od_amt,
  frstamt_tft_amt,
  frstamt_dryn_amt,
  frstamt_drlcn_amt,
  frstamt_vlnty_amt,
  frstamt_cmplsry_amt,
  frstamt_watft_amt,
  frstamt_wottft_amt,
  frstamt_tppc_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch') }}
ORDER BY frstamt_code, valid_from
