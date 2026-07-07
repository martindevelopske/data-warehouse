-- source: CRM.tq_crm.tqc_spr_to_load  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprshtdesc') AS sprshtdesc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprpostal') AS sprpostal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprphysical') AS sprphysical,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sptcode')   AS sptcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobile')   AS mobile,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone2')   AS phone2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_spr_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
