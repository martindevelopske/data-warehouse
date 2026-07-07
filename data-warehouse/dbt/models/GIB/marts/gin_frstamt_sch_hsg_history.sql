-- source: stg_gin_frstamt_sch_hsg  pk: frstamthsg_code
SELECT
  frstamthsg_code,
  frstamthsg_ad_amt,
  frstamthsg_pol_batch_no,
  frstamthsg_polin_code,
  frstamthsg_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frstamthsg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frstamt_sch_hsg') }}
ORDER BY frstamthsg_code, valid_from
