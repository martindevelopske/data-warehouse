-- source: GIB.tq_gis.claimfile_metadata  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdate') AS lossdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reportdate') AS reportdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl')       AS scl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorseno') AS endorseno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_ipu_property_id') AS cmb_ipu_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdesc') AS lossdesc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agentcode') AS agentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentname') AS agentname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cltcode')   AS cltcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientsname') AS clientsname,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claimfile_metadata'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
