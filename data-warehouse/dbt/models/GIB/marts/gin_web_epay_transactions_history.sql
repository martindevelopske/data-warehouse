-- source: stg_gin_web_epay_transactions  pk: epay_id
SELECT
  epay_id,
  epay_ggts_ipay_ref_no,
  epay_date,
  epay_trans_ref_no,
  epay_pay_mode,
  epay_amount,
  epay_rct_amount,
  epay_email,
  epay_mobile_no,
  epay_prp_code,
  epay_pol_batch_no,
  epay_pol_policy_no,
  epay_desc,
  epay_posted,
  epay_fully_paid,
  epay_balance_amt,
  epay_3rdparty_status,
  epay_tq_status,
  epay_tstamp,
  epay_wallet,
  epay_ggts_trans_no,
  epay_trans_code,
  epay_rct_no,
  epay_rct_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY epay_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_epay_transactions') }}
ORDER BY epay_id, valid_from
