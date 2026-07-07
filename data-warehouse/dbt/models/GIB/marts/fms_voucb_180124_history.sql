-- source: stg_fms_voucb_180124  pk: vcb_no
SELECT
  vcb_no,
  vcb_btc_prd_period,
  vcb_btc_prd_brh_code,
  vcb_btc_prd_yer_year,
  vcb_btc_no,
  vcb_cur_code,
  vcb_type,
  vcb_dt,
  vcb_status,
  vcb_description,
  vcb_ref,
  vcb_raised_by,
  vcb_raised_on,
  vcb_passed_by,
  vcb_passed_on,
  vcb_chq_no,
  vcb_chq_dt,
  vcb_currate,
  vcb_mode,
  vcb_code,
  vcb_reversed,
  vcb_fixed_exch_rate,
  vcb_fixed_exch_cur_rate,
  vcb_reversal_status,
  vcb_reversal_vcb_no,
  vcb_btt_code,
  vcb_source_bct_code,
  vcb_transfer_amount,
  vcb_vcb_no,
  vcb_itfc_trans_code,
  vcb_itfc_ref3,
  vcb_vouch_status,
  vcb_auth_by,
  vcb_reject_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vcb_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_voucb_180124') }}
ORDER BY vcb_no, valid_from
