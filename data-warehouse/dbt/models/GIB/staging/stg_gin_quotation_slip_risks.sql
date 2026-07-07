-- source: GIB.tq_gis.gin_quotation_slip_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_code')  AS qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_qsp_code') AS qsr_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_scl_code') AS qsr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_covt_code') AS qsr_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_quos_code') AS qsr_quos_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_property_id') AS qsr_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_item_desc') AS qsr_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_wef')  AS qsr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_wet')  AS qsr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsr_value') AS qsr_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_cvt_desc') AS qsr_cvt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsr_location') AS qsr_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
