-- source: stg_gin_subclass_cover_types  pk: sclcovt_code
SELECT
  sclcovt_code,
  sclcovt_covt_code,
  sclcovt_covt_sht_desc,
  sclcovt_scl_code,
  sclcovt_ct_code,
  sclcovt_ct_sht_desc,
  sclcovt_min_prem,
  sclcovt_endos_min_prem,
  sclcovt_desc,
  sclcovt_default,
  sclcovt_dlt_si_cur_code,
  sclcovt_dlt_si_exc_rate,
  sclcovt_default_si,
  sclcovt_install_type,
  sclcovt_max_installs,
  sclcovt_pymt_install_pcts,
  sclcovt_install_periods,
  sclcovt_minimum_prem,
  sclcovt_surv_val_req,
  sclcovt_web_show,
  sclcovt_val_limit_amt,
  sclcovt_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sclcovt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subclass_cover_types') }}
ORDER BY sclcovt_code, valid_from
