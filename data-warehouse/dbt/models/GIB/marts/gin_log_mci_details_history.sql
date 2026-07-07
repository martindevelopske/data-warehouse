-- source: stg_gin_log_mci_details  pk: mclg_code
SELECT
  mclg_code,
  mclg_ipu_code,
  mclg_pol_batch_no,
  mclg_si,
  mclg_tl,
  mclg_sd,
  mclg_phf,
  mclg_premium,
  mclg_pol_policy_no,
  mclg_cur_symbol,
  mclg_cert_no,
  mclg_importer_name,
  mclg_importer_pin,
  mclg_exporter_name,
  mclg_exporter_pin,
  mclg_customsentrynumber,
  mclg_partshipmentind,
  mclg_parentucr,
  mclg_orig_country,
  mclg_dest_country,
  mclg_orig_port,
  mclg_dest_port,
  mclg_vessel,
  mclg_marks_nos,
  mclg_eta,
  mclg_goods_desc,
  mclg_ucr_code,
  mclg_broker_pin,
  mclg_broker_name,
  mclg_voyage_no,
  mclg_status,
  mclg_msg,
  mclg_prepared_date,
  mclg_type,
  mclg_submited,
  mclg_mci_no,
  mclg_cancelled,
  mclg_validated,
  mclg_cancellation_msg,
  mclg_cancellation_code,
  mclg_pol_no,
  mclg_batch_no,
  mclg_transhipping,
  mclg_clearing_agent,
  mclg_awb_bl_no,
  mclg_basis_of_valuation,
  mclg_validate_ucr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mclg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_log_mci_details') }}
ORDER BY mclg_code, valid_from
