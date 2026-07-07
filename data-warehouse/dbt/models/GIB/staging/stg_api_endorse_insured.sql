-- source: GIB.tq_gis.api_endorse_insured  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_id')   AS endi_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_session_id') AS endi_session_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_ipu_code') AS endi_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_client_code') AS endi_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_property_id') AS endi_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_item_desc') AS endi_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_wef') AS endi_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_wet') AS endi_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_binder_code') AS endi_binder_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_covertype_code') AS endi_covertype_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_location') AS endi_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_town') AS endi_town,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endi_riskprem_amt') AS endi_riskprem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endi_add_edit') AS endi_add_edit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_endorse_insured'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
