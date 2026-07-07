-- source: stg_gin_agent_certificates14022018  pk: agc_code
SELECT
  agc_code,
  agc_cert_from,
  agc_cert_to,
  agc_cert_year,
  agc_alloc_date,
  agc_alloc_remarks,
  agc_alloc_user,
  agc_scl_code,
  agc_prefix,
  agc_postfix,
  agc_ct_code,
  agc_ct_sht_desc,
  agc_cer_code,
  agc_agnt_sht_desc,
  agc_agnt_agent_code,
  agc_cer_lot_id,
  agc_brn_code,
  agc_brn_sht_desc,
  agc_lot_no,
  agc_cert_type,
  agc_last_printed_cert,
  agc_current_stock,
  agc_return_remarks,
  agc_returned,
  agc_return_date,
  agc_source_agn_code,
  agc_source_agn_sht_desc,
  agc_cert_allocated,
  agc_div_code,
  agc_status,
  agc_reorder_level,
  agc_agc_code,
  agc_usr_code,
  agc_cpa_code,
  agc_replaceable,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agent_certificates14022018') }}
ORDER BY agc_code, valid_from
