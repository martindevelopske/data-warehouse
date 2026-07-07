-- source: stg_gin_frstamt_sch_cft  pk: frstamtcft_code
SELECT
  frstamtcft_code,
  frstamtcft_pol_batch_no,
  frstamtcft_fst_amt,
  frstamtcft_perc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamtcft_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_cft') }}
ORDER BY frstamtcft_code, valid_from
