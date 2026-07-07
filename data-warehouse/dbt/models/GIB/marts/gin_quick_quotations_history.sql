-- source: stg_gin_quick_quotations  pk: qqtn_code
SELECT
  qqtn_code,
  qqtn_date,
  qqtn_pro_code,
  qqtn_pro_sht_desc,
  qqtn_wef_date,
  qqtn_wet_date,
  qqtn_value,
  qqtn_scl_code,
  qqtn_covt_code,
  qqtn_covt_sht_desc,
  qqtn_premium,
  qqtn_bind_code,
  qqtn_min_premium_used,
  qqtn_fp,
  qqtn_com_rate,
  qqtn_sub_comm_rate,
  qqtn_annual_prem,
  qqtn_comm_amt,
  qqtn_sub_comm_amt,
  qqtn_fap,
  qqtn_agn_code,
  qqtn_ncd_level,
  qqtn_sub_agn_code,
  qqtn_ipu_property_id,
  qqtn_ipu_desc,
  qqtn_tcb_code,
  qqtn_clnt_ref,
  qqtn_no,
  qqtn_tot_premium,
  qqtn_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qqtn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quick_quotations') }}
ORDER BY qqtn_code, valid_from
