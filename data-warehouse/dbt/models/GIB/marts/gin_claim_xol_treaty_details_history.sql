-- source: stg_gin_claim_xol_treaty_details  pk: cxtd_code
SELECT
  cxtd_code,
  cxtd_xols_code,
  cxtd_clm_no,
  cxtd_amount,
  cxtd_scl_code,
  cxtd_eve_code,
  cxtd_eve_sht_desc,
  cxtd_amt_to_cede,
  cxtd_date,
  cxtd_xas_code,
  cxtd_xol_code,
  cxtd_excess_amt,
  cxtd_authorized,
  cxtd_date_auth,
  cxtd_clm_year,
  cxtd_prev_code,
  cxtd_status,
  cxtd_comp_ret_amt,
  cxtd_cxd_code,
  cxtd_ggt_trans_no,
  cxtd_amt_to_cede_use,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cxtd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_xol_treaty_details') }}
ORDER BY cxtd_code, valid_from
