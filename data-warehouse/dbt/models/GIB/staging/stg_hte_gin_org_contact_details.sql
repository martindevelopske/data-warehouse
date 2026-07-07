-- source: GIB.tq_gis.hte_gin_org_contact_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orcd_code') AS orcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orcd_organization_code') AS orcd_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orcd_orgc_code') AS orcd_orgc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orcd_version') AS orcd_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orcd_default') AS orcd_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orcd_description') AS orcd_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orcd_value') AS orcd_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_org_contact_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
