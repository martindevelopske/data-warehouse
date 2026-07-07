-- source: GIB.tq_gis.gin_clm_generic  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcl_code')  AS gcl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_cmb_claim_no') AS gcl_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_1')    AS gcl_1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_2')    AS gcl_2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_3')    AS gcl_3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_4')    AS gcl_4,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_5')    AS gcl_5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_6')    AS gcl_6,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_7')    AS gcl_7,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_8')    AS gcl_8,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_9')    AS gcl_9,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_10')   AS gcl_10,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_11')   AS gcl_11,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_12')   AS gcl_12,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_13')   AS gcl_13,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_14')   AS gcl_14,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_15')   AS gcl_15,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_16')   AS gcl_16,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_17')   AS gcl_17,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_18')   AS gcl_18,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_19')   AS gcl_19,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_20')   AS gcl_20,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_21')   AS gcl_21,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_22')   AS gcl_22,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_23')   AS gcl_23,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_24')   AS gcl_24,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcl_25')   AS gcl_25,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_generic'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
