-- source: GIB.tq_gis.gin_theft_property_desc  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_item_no') AS tpd_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpd_property_desc') AS tpd_property_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_property_value') AS tpd_property_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_sum_insured') AS tpd_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_ipu_code') AS tpd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_code')  AS tpd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_qr_code') AS tpd_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpd_qsr_code') AS tpd_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpd_location') AS tpd_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_theft_property_desc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
