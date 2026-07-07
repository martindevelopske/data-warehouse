-- source: stg_gin_xol_prem_payment_dtls  pk: xppd_code
SELECT
  xppd_code,
  xppd_xpp_code,
  xppd_amount,
  xppd_xolp_code,
  xppd_authorized,
  xppd_authorized_by,
  xppd_agnt_agent_code,
  xppd_authorized_date,
  xppd_date,
  xppd_xp_code,
  xppd_rate,
  xppd_cur_code,
  xppd_gl_account,
  xppd_cur_symbol,
  xppd_agn_name,
  xppd_drcr_no,
  xppd_posted_by,
  xppd_prem_tax,
  xppd_rein_tax,
  xppd_net_payable,
  xppd_cur_new_rate,
  xppd_cur_new_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xppd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_prem_payment_dtls') }}
ORDER BY xppd_code, valid_from
