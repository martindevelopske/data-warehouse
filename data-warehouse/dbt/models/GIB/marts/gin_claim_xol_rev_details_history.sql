-- source: stg_gin_claim_xol_rev_details  pk: cxrd_code
SELECT
  cxrd_code,
  cxrd_xols_code,
  cxrd_clm_no,
  cxrd_amount,
  cxrd_scl_code,
  cxrd_eve_code,
  cxrd_eve_sht_desc,
  cxrd_amt_to_cede,
  cxrd_date,
  cxrd_xas_code,
  cxrd_xol_code,
  cxrd_excess_amt,
  cxrd_authorized,
  cxrd_date_auth,
  cxrd_clm_year,
  cxrd_prev_code,
  cxrd_status,
  cxrd_comp_ret_amt,
  cxrd_cxr_code,
  cxrd_ggt_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cxrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_xol_rev_details') }}
ORDER BY cxrd_code, valid_from
