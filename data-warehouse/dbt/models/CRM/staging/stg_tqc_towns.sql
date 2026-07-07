-- source: CRM.tq_crm.tqc_towns  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_code')  AS twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_cou_code') AS twn_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_sht_desc') AS twn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_name') AS twn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_sts_code') AS twn_sts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_aims_code') AS twn_aims_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_aims_dist_code') AS twn_aims_dist_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_fetched_from_aims') AS twn_fetched_from_aims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_dist_code') AS twn_dist_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_by') AS twn_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_date') AS twn_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_by') AS twn_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_date') AS twn_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_towns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
