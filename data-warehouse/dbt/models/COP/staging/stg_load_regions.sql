-- source: COP.tq_crm.load_regions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'REGIONCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'REGIONCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'regioncode')) AS regioncode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REGIONNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'REGIONNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'regionname')) AS regionname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REGION_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'REGION_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'region_wef')) AS region_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
