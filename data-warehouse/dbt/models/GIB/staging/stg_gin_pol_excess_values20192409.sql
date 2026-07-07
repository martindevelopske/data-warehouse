-- source: GIB.tq_gis.gin_pol_excess_values20192409  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_code') AS excpv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_exc_code') AS excpv_exc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_pol_batch_no') AS excpv_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excpv_value') AS excpv_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_itm_no') AS excpv_itm_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excpv_narration') AS excpv_narration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_ipu_code') AS excpv_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excpv_qr_code') AS excpv_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_excess_values20192409'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
