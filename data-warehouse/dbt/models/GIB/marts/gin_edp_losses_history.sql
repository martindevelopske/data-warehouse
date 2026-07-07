-- source: stg_gin_edp_losses  pk: edpl_code
SELECT
  edpl_code,
  edpl_manf,
  edpl_type,
  edpl_manf_yr,
  edpl_owner,
  edpl_lease_liab,
  edpl_daily_whrs,
  edpl_bakup_hrs,
  edpl_bakup_cost,
  edpl_bakup_dys,
  edpl_ups,
  edpl_ups_val_incl,
  edpl_air_con,
  edpl_alt_sys,
  edpl_out_sys,
  edpl_out_own,
  edpl_own_addr,
  edpl_spcond,
  edpl_usg_freq,
  edpl_max_dur,
  edpl_max_cost,
  edpl_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY edpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_edp_losses') }}
ORDER BY edpl_code, valid_from
