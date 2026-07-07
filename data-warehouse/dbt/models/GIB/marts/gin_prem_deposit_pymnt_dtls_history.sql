-- source: stg_gin_prem_deposit_pymnt_dtls  pk: pdp_code
SELECT
  pdp_code,
  pdp_adf_code,
  pdp_afp_code,
  pdp_amount,
  pdp_agnt_agent_code,
  pdp_date,
  pdp_trpa_code,
  pdp_rate,
  pdp_gl_account,
  pdp_cur_code,
  pdp_cur_symbol,
  pdp_posted_by,
  pdp_drcr_no,
  pdp_authorized,
  pdp_authorized_by,
  pdp_authorized_date,
  pdp_settlement,
  pdp_balance,
  pdp_net_amt,
  pdp_comm_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prem_deposit_pymnt_dtls') }}
ORDER BY pdp_code, valid_from
