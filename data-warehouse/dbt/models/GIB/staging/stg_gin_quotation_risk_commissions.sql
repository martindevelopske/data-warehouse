-- source: GIB.tq_gis.gin_quotation_risk_commissions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_code')  AS qrc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_qr_code') AS qrc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_quot_code') AS qrc_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_agn_code') AS qrc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_trans_code') AS qrc_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_act_code') AS qrc_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_trnt_code') AS qrc_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_group') AS qrc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_used_rate') AS qrc_used_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_setup_rate') AS qrc_setup_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_disc_rate') AS qrc_disc_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_disc_type') AS qrc_disc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_amount') AS qrc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_whtax_rate') AS qrc_whtax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_whtax_amount') AS qrc_whtax_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_disc_amount') AS qrc_disc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_override_comm') AS qrc_override_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_division_factor') AS qrc_division_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_range_from') AS qrc_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_range_to') AS qrc_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_rate_type') AS qrc_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_risk_commissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
