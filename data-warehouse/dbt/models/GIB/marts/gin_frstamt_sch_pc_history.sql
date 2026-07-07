-- source: stg_gin_frstamt_sch_pc  pk: frstamtpc_code
SELECT
  frstamtpc_code,
  frstamtpc_pol_batch_no,
  frstamtpc_fst_amt,
  frstamtpc_perc,
  frstamtpc_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamtpc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_pc') }}
ORDER BY frstamtpc_code, valid_from
