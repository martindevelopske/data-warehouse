-- source: GIB.tq_gis.gin_sports_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_code')   AS sp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_ipu_code') AS sp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_item')  AS sp_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_item_desc') AS sp_item_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_amt')    AS sp_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_itemno') AS sp_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_qr_code') AS sp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_qsr_code') AS sp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_sports_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
