-- source: GIB.tq_gis.gin_first_loss_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'firstlr_code') AS firstlr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'firstlr_from') AS firstlr_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'firstlr_not_exceeding') AS firstlr_not_exceeding,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'firstlr_annual_disc_rate') AS firstlr_annual_disc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'firstlr_div_factor') AS firstlr_div_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'firstlr_wef') AS firstlr_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_first_loss_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
