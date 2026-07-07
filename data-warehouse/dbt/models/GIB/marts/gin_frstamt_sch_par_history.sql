-- source: stg_gin_frstamt_sch_par  pk: frstamtpar_code
SELECT
  frstamtpar_code,
  frstamtpar_fst_amt,
  frstamtpar_pol_batch_no,
  frstamtpar_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamtpar_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_par') }}
ORDER BY frstamtpar_code, valid_from
