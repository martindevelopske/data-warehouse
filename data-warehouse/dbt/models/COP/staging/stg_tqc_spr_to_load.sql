-- source: COP.tq_crm.tqc_spr_to_load  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSHTDESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSHTDESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprshtdesc')) AS sprshtdesc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'name')) AS name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRPOSTAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRPOSTAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprpostal')) AS sprpostal,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRPHYSICAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRPHYSICAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprphysical')) AS sprphysical,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sptcode')) AS sptcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOBILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOBILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mobile')) AS mobile,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'email')) AS email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'phone2')) AS phone2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')) AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_spr_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
