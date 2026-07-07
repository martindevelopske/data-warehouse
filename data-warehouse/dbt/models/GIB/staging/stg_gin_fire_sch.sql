-- source: GIB.tq_gis.gin_fire_sch  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_code') AS fsch_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_ipu_code') AS fsch_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_property_insured') AS fsch_property_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_amt')  AS fsch_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_declared_amt') AS fsch_declared_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_item_no') AS fsch_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_section') AS fsch_section,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_qr_code') AS fsch_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_qsr_code') AS fsch_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_location') AS fsch_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_first_loss') AS fsch_first_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_limit_aol') AS fsch_limit_aol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_risk_type') AS fsch_risk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_name') AS fsch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_address_line') AS fsch_address_line,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_city') AS fsch_city,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_state') AS fsch_state,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_fire_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
