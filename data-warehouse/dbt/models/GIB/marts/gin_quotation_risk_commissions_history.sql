-- source: stg_gin_quotation_risk_commissions  pk: qrc_code
SELECT
  qrc_code,
  qrc_qr_code,
  qrc_quot_code,
  qrc_agn_code,
  qrc_trans_code,
  qrc_act_code,
  qrc_trnt_code,
  qrc_group,
  qrc_used_rate,
  qrc_setup_rate,
  qrc_disc_rate,
  qrc_disc_type,
  qrc_amount,
  qrc_whtax_rate,
  qrc_whtax_amount,
  qrc_disc_amount,
  qrc_override_comm,
  qrc_division_factor,
  qrc_range_from,
  qrc_range_to,
  qrc_rate_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_risk_commissions') }}
ORDER BY qrc_code, valid_from
