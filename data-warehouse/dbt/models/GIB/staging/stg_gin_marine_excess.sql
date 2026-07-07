-- source: GIB.tq_gis.gin_marine_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'me_ipu_code') AS me_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'me_ipu_pol_batch_no') AS me_ipu_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'me_construct_loss') AS me_construct_loss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'me_excess_min') AS me_excess_min,
  JSONExtractString(if(op = 'd', before_data, after_data), 'me_nominated_agn') AS me_nominated_agn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'me_code')   AS me_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'me_excess_perc') AS me_excess_perc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'me_tppd')  AS me_tppd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
