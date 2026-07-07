-- source: GIB.tq_gis.temp_ik1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prcode')    AS prcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_tran_type') AS rskrg_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batch')     AS batch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorse')  AS endorse,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclprem')   AS sclprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbcom')   AS sclbcom,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_ik1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
