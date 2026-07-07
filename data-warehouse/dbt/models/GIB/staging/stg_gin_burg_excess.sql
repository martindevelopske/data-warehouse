-- source: GIB.tq_gis.gin_burg_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bexe_code') AS bexe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bexe_ipu_code') AS bexe_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bexe_excess_amt') AS bexe_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bexe_excess_minimum') AS bexe_excess_minimum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bexe_premises') AS bexe_premises,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bexe_sum_insured') AS bexe_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bexe_qsr_code') AS bexe_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bexe_qr_code') AS bexe_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_burg_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
