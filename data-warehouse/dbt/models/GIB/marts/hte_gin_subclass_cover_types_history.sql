-- source: stg_hte_gin_subclass_cover_types  pk: rn_
SELECT
  rn_,
  sclcovt_code,
  sclcovt_covt_code,
  sclcovt_ct_code,
  sclcovt_default_si,
  sclcovt_dlt_si_cur_code,
  sclcovt_dlt_si_exc_rate,
  sclcovt_max_installs,
  sclcovt_min_prem,
  sclcovt_organization_code,
  sclcovt_scl_code,
  sclcovt_covt_sht_desc,
  sclcovt_ct_sht_desc,
  sclcovt_default,
  sclcovt_desc,
  sclcovt_install_periods,
  sclcovt_install_type,
  sclcovt_pymt_install_pcts,
  sclcovt_surv_val_req,
  sclcovt_web_show,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_subclass_cover_types') }}
ORDER BY rn_, valid_from
