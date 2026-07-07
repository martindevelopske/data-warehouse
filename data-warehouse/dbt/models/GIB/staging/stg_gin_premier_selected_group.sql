-- source: GIB.tq_gis.gin_premier_selected_group  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_code')   AS ps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_quot_code') AS ps_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_qr_code') AS ps_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_qp_code') AS ps_qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_gpg_code') AS ps_gpg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ps_gpg_name') AS ps_gpg_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ps_gpg_desc') AS ps_gpg_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ps_sect_code') AS ps_sect_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_premier_selected_group'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
