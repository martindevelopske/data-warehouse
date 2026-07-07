-- source: stg_gin_accumulations  pk: accs_code
SELECT
  accs_code,
  accs_sza_code,
  accs_sza_sht_desc,
  accs_pro_code,
  accs_scl_code,
  accs_quz_code,
  accs_quz_sht_desc,
  accs_si_amount,
  accs_premium,
  accs_pro_sht_desc,
  accs_year,
  accs_month,
  accs_comp_net_ret_si,
  accs_comp_gross_ret_si,
  accs_comp_net_ret_prem,
  accs_comp_gross_ret_prem,
  accs_madatory_trt,
  accs_madatory_prem,
  accs_prop_treaties_si,
  accs_prop_treaties_prem,
  accs_facre_si,
  accs_facre_prem,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accumulations') }}
ORDER BY accs_code, valid_from
