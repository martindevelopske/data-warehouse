-- source: GIB.tq_gis.gin_marine_cargos_lv1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_conveyance') AS maca_conveyance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_period') AS maca_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_voyage') AS maca_voyage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_cargo_desc') AS maca_cargo_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_rates') AS maca_rates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_premium') AS maca_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_sum_insured') AS maca_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_bottom_limit') AS maca_bottom_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_excess') AS maca_excess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_value_basis') AS maca_value_basis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_single_sending') AS maca_single_sending,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maca_code') AS maca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maca_ipu_code') AS maca_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_per') AS maca_per,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_packaging') AS maca_packaging,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_conditions') AS maca_conditions,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_cargos_lv1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
