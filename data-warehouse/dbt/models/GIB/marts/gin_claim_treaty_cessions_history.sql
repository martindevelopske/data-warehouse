-- source: stg_gin_claim_treaty_cessions  pk: ctrtc_code
SELECT
  ctrtc_code,
  ctrtc_rei_code,
  ctrtc_cmb_claim_no,
  ctrtc_uwyr,
  ctrtc_rate,
  ctrtc_pol_batch_no,
  ctrtc_scl_code,
  ctrtc_pol_cur_code,
  ctrtc_trt_cur_code,
  ctrtc_pol_cur_symbol,
  ctrtc_trt_cur_symbol,
  ctrtc_trs_code,
  ctrtc_rei_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctrtc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_treaty_cessions') }}
ORDER BY ctrtc_code, valid_from
