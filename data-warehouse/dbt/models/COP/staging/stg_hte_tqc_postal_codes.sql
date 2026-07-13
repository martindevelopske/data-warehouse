-- source: COP.tq_crm.hte_tqc_postal_codes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_code')) AS pst_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PST_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PST_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_twn_code')) AS pst_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pst_desc')) AS pst_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PST_ZIP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PST_ZIP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pst_zip_code')) AS pst_zip_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_postal_codes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
