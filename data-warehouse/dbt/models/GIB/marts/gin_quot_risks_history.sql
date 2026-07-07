-- source: stg_gin_quot_risks  pk: qr_code
SELECT
  qr_code,
  qr_quot_code,
  qr_quot_no,
  qr_quot_revision_no,
  qr_property_id,
  qr_item_desc,
  qr_qty,
  qr_value,
  qr_scl_code,
  qr_qp_code,
  qr_covt_code,
  qr_covt_sht_desc,
  qr_premium,
  qr_bind_code,
  qr_wef,
  qr_wet,
  qr_ncd_level,
  qr_com_rate,
  qr_comm_amt,
  qr_prp_code,
  qr_prp_sht_desc,
  qr_annual_prem,
  qr_cover_days,
  qr_comment,
  qr_enforce_cvt_min_prem,
  qr_min_premium_used,
  qr_fp,
  qr_sub_comm_amt,
  qr_sub_comm_rate,
  qr_prs_code,
  qr_clnt_type,
  qr_mktr_com_rate,
  qr_mktr_com_amt,
  qr_allowed_comm_rate,
  qr_lta_comm_rate,
  qr_lta_comm_amt,
  qr_conveyance_type,
  qr_risk_category,
  qr_covt_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risks') }}
ORDER BY qr_code, valid_from
