-- source: stg_gin_web_log_mci_details  pk: mclg_code
SELECT
  mclg_code,
  mclg_ipu_code,
  mclg_prepared_date,
  mclg_batch_no,
  mclg_si,
  mclg_tl,
  mclg_sd,
  mclg_phf,
  mclg_premium,
  mclg_pol_no,
  mclg_cur_symbol,
  mclg_cert_no,
  mclg_importer_name,
  mclg_importer_pin,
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
  mclg_cancelled,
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
FROM {{ ref('stg_gin_web_log_mci_details') }}
ORDER BY mclg_code, valid_from
