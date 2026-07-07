-- source: stg_gin_frstamt_sch_bld  pk: frstamtbld_code
SELECT
  frstamtbld_code,
  frstamtbld_pol_batch_no,
  frstamtbld_sbst_amt,
  frstamtbld_polin_code,
  frstamtbld_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamtbld_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_bld') }}
ORDER BY frstamtbld_code, valid_from
