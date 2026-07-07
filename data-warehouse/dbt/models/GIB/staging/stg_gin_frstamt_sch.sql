-- source: GIB.tq_gis.gin_frstamt_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamt_code') AS frstamt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamt_pol_batch_no') AS frstamt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_od_amt') AS frstamt_od_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_tft_amt') AS frstamt_tft_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_dryn_amt') AS frstamt_dryn_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_drlcn_amt') AS frstamt_drlcn_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_vlnty_amt') AS frstamt_vlnty_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_cmplsry_amt') AS frstamt_cmplsry_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_watft_amt') AS frstamt_watft_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_wottft_amt') AS frstamt_wottft_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamt_tppc_amt') AS frstamt_tppc_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
