-- source: stg_gin_ncd_rates  pk: ncdr_code
SELECT
  ncdr_code,
  ncdr_scl_code,
  ncdr_sclcovt_code,
  ncdr_covt_code,
  ncdr_sect_code,
  ncdr_sect_sht_desc,
  ncdr_lvl,
  ncdr_rt_type,
  ncdr_ind_pct,
  ncdr_flr_rngf,
  ncdr_flr_rngt,
  ncdr_flt_pct,
  ncdr_max_cmpy_vhcl,
  ncdr_max_ind_vhcl,
  ncdr_loss_ratio_yrs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ncdr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ncd_rates') }}
ORDER BY ncdr_code, valid_from
