-- source: stg_gin_ren_schedule_rpts  pk: rschrt_pol_batch_no
SELECT
  rschrt_pol_batch_no,
  rschrt_user,
  rschrt_uwscr,
  rschrt_report,
  rschrt_policy_no,
  rschrt_uwyr,
  rschrt_wef_dt,
  rschrt_wet_dt,
  rschrt_pro_code,
  rschrt_renewal_dt,
  rschrt_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rschrt_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_schedule_rpts') }}
ORDER BY rschrt_pol_batch_no, valid_from
