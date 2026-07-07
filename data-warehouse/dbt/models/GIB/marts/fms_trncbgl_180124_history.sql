-- source: stg_fms_trncbgl_180124  pk: tcg_no
SELECT
  tcg_no,
  tcg_tcb_no,
  tcg_tcb_vcb_no,
  tcg_tcb_vcb_btc_prd_period,
  tcg_tcb_vcb_btc_prd_brh_code,
  tcg_tcb_vcb_btc_prd_yer_year,
  tcg_tcb_vcb_btc_no,
  tcg_side,
  tcg_bcamt,
  tcg_fcamt,
  tcg_narrative,
  tcg_crt_acc_number,
  tcg_crt_acc_org_code,
  tcg_crt_brh_code,
  tcg_tcb_ccb_code,
  tcg_esc_code,
  tcg_auto_apportion,
  tcg_div_code,
  tcg_sbu_code,
  tcg_location_code,
  tcg_prod_code,
  tcg_prod_source,
  tcg_itfc_ref3,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcg_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_trncbgl_180124') }}
ORDER BY tcg_no, valid_from
