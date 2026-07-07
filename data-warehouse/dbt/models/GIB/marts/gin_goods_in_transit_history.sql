-- source: stg_gin_goods_in_transit  pk: git_code
SELECT
  git_code,
  git_scheme,
  git_long_dist,
  git_doc_delivery,
  git_garage,
  git_closed_body,
  git_loaders,
  git_veh_unattended,
  git_safty_measures,
  git_sec_dev,
  git_emp_ref,
  git_drv_lic_det,
  git_alp_proposal_no,
  git_fire_ext,
  git_ipp_code,
  git_ipu_code,
  git_territory,
  git_business_period,
  git_loss_details,
  git_trade,
  git_goods_desc,
  git_annual_carry,
  git_liability,
  in_resist_protection,
  gin_resist_protection,
  gin_prev_insured,
  git_prev_insured,
  git_resist_protection,
  git_declined_prop,
  git_increase_premium,
  git_cancel_policy,
  git_insurance_commence,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY git_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_goods_in_transit') }}
ORDER BY git_code, valid_from
