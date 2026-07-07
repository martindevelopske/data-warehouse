-- source: stg_gin_claim_xol_excess_details  pk: cxed_code
SELECT
  cxed_code,
  cxed_xols_code,
  cxed_clm_no,
  cxed_amount,
  cxed_scl_code,
  cxed_eve_code,
  cxed_eve_sht_desc,
  cxed_amt_to_cede,
  cxed_date,
  cxed_xas_code,
  cxed_xol_code,
  cxed_excess_amt,
  cxed_authorized,
  cxed_date_auth,
  cxed_clm_year,
  cxed_prev_code,
  cxed_status,
  cxed_comp_ret_amt,
  cxed_cxr_code,
  cxed_ggt_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cxed_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_xol_excess_details') }}
ORDER BY cxed_code, valid_from
