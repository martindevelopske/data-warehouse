-- source: GIB.tq_gis.gin_firets_workmens_comp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_number_employed') AS fwcts_number_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fwcts_workmen_type') AS fwcts_workmen_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_code') AS fwcts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_amt') AS fwcts_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_itemno') AS fwcts_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_fwctsp_code') AS fwcts_fwctsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwcts_ipu_code') AS fwcts_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_firets_workmens_comp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
