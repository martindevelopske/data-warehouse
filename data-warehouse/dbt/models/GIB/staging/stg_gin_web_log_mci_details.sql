-- source: GIB.tq_gis.gin_web_log_mci_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_code') AS mclg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_ipu_code') AS mclg_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_prepared_date') AS mclg_prepared_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_batch_no') AS mclg_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_si')   AS mclg_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_tl')   AS mclg_tl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_sd')   AS mclg_sd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_phf')  AS mclg_phf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclg_premium') AS mclg_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_pol_no') AS mclg_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_cur_symbol') AS mclg_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_cert_no') AS mclg_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_importer_name') AS mclg_importer_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_importer_pin') AS mclg_importer_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_orig_country') AS mclg_orig_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_dest_country') AS mclg_dest_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_orig_port') AS mclg_orig_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_dest_port') AS mclg_dest_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_vessel') AS mclg_vessel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_marks_nos') AS mclg_marks_nos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_eta') AS mclg_eta,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_goods_desc') AS mclg_goods_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_ucr_code') AS mclg_ucr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_broker_pin') AS mclg_broker_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_broker_name') AS mclg_broker_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_voyage_no') AS mclg_voyage_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_status') AS mclg_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_msg') AS mclg_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclg_cancelled') AS mclg_cancelled,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_log_mci_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
