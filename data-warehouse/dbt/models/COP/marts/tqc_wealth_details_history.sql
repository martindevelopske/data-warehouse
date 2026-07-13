-- source: stg_tqc_wealth_details  pk: wlth_code
SELECT
  wlth_code,
  wlth_tpa_code,
  wlth_fund_source,
  wlth_employed,
  wlth_self_employed,
  wlth_marital_status,
  wlth_occupation_code,
  wlth_sector_code,
  wlth_citizen_cou_code,
  wlth_nationlty_cou_code,
  wlth_cr,
  wlth_cr_year,
  wlth_insurance_purpose,
  wlth_premium_freq,
  wlth_distribute_channel,
  wlth_operating_cou_code,
  wlth_parent_cou_code,
  wlth_trading_name,
  wlth_registered_name,
  wlth_cert_reg_no,
  wlth_cert_reg_year,
  wlth_sou_code,
  wlth_modified_by,
  wlth_modified_date,
  wlth_created_date,
  wlth_created_by,
  wlth_parent_company,
  wlth_category,
  wlth_mode_of_identity,
  wlth_id_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wlth_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_wealth_details') }}
ORDER BY wlth_code, valid_from
