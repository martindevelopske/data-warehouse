-- source: stg_hte_gin_agent_certificates  pk: rn_
SELECT
  rn_,
  agc_agnt_agent_code,
  agc_brn_code,
  agc_cert_from,
  agc_cert_to,
  agc_code,
  agc_cpa_code,
  agc_ct_code,
  agc_last_printed_cert,
  agc_source_agn_code,
  agc_brn_sht_desc,
  agc_cer_lot_id,
  agc_current_stock,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_hte_gin_agent_certificates') }}
ORDER BY rn_, valid_from
