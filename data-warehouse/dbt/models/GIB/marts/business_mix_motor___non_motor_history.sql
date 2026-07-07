-- source: stg_business_mix_motor___non_motor  pk: branch
SELECT
  branch,
  tran_year,
  tran_month,
  ordr,
  motor_premium,
  non_motor_premium,
  etl_load_date,
  act_code,
  act_account_type,
  act_type_sht_desc,
  act_wthtx_rate,
  act_type_id,
  act_comm_reserve_rate,
  act_max_adv_amt,
  act_max_adv_rpymt_prd,
  act_rcpts_include_comm,
  act_overide_rate,
  act_id_serial_format,
  act_vat_rate,
  act_format,
  act_odl_code,
  act_no_gen_code,
  act_type_sht_desc_bkp,
  act_commision_levy_rate,
  act_org_code,
  act_next_no,
  act_suffix,
  act_lta_whtx_rate,
  act_fxd_alphabet,
  act_channel,
  act_payment_detail,
  act_payment_plan,
  act_credit_pol_appl,
  act_gl_acc_no,
  act_local_int_app,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY branch ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_business_mix_motor___non_motor') }}
ORDER BY branch, valid_from
