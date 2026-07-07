-- source: GIB.tq_gis.gin_pa_sch_excess  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paexc_code') AS paexc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paexc_ipu_code') AS paexc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paexc_excess_amt') AS paexc_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paexc_excess_minimum') AS paexc_excess_minimum,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_pa_sch_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
