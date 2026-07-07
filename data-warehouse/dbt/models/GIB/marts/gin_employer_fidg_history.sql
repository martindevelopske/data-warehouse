-- source: stg_gin_employer_fidg  pk: fidg_code
SELECT
  fidg_code,
  fidg_all_emp,
  fidg_exception_reason,
  fidg_si_security,
  fidg_si_security_details,
  fidg_travel_collect,
  fidg_all_other_emp,
  fidg_ac_check,
  fidg_cash_reconcile,
  fidg_audit,
  fidg_customer_ac,
  fidg_trvl_stock,
  fidg_bar_stock,
  fidg_other_stock,
  fidg_suprice_check,
  fidg_check_cards,
  fidg_check_wages,
  fidg_sign_cheques,
  fidg_emp_sign_cheques,
  fidg_defalc_money,
  fidg_defalc_stock,
  fidg_defalc_money_dets,
  fidg_defalc_stock_dets,
  fidg_sys_check,
  fidg_sys_check_dets,
  fidg_inp_code,
  fidg_polin_code,
  fidg_ipu_code,
  fidg_qr_code,
  fidg_qsr_code,
  fidg_insureds,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fidg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_employer_fidg') }}
ORDER BY fidg_code, valid_from
