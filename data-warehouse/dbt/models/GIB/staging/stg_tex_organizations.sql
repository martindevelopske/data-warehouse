-- source: GIB.tq_gis.tex_organizations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'org_code')  AS org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_business_reg_no') AS org_business_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_name') AS org_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_regulator_reg_no') AS org_regulator_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_sht_desc') AS org_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_tax_no') AS org_tax_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'address_add_code') AS address_add_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_organizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
