-- source: GIB.tq_gis.recserrors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_nor') AS mtran_nor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_nod') AS mtran_nod,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_amountd') AS mtran_amountd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_amountr') AS mtran_amountr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_net_amtr') AS mtran_net_amtr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_net_amtd') AS mtran_net_amtd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_settlementr') AS mtran_settlementr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_settlementd') AS mtran_settlementd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_balancer') AS mtran_balancer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_balanced') AS mtran_balanced,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netcomcal') AS netcomcal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_net_comm') AS cop_net_comm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'recserrors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
