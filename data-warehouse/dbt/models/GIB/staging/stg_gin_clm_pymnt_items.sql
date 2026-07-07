-- source: GIB.tq_gis.gin_clm_pymnt_items  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpdi_code') AS cpdi_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_desc') AS cpdi_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_vatable') AS cpdi_vatable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_whtx') AS cpdi_whtx,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_mandatory') AS cpdi_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_level') AS cpdi_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_vat_inclusive') AS cpdi_vat_inclusive,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpdi_exciseduty') AS cpdi_exciseduty,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_pymnt_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
