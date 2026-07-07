-- source: GIB.tq_gis.gin_arisks_contents  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_code')  AS gac_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_ipu_code') AS gac_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_item')  AS gac_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gac_description') AS gac_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_sum_insured') AS gac_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_excess_amt') AS gac_excess_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_minimum_amt') AS gac_minimum_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_qr_code') AS gac_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gac_qsr_code') AS gac_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gac_item_breakdown') AS gac_item_breakdown,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gac_valuation_basis') AS gac_valuation_basis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gac_section') AS gac_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gac_event_dates_desc') AS gac_event_dates_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_arisks_contents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
