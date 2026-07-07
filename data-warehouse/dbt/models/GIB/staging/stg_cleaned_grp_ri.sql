-- source: GIB.tq_gis.cleaned_grp_ri  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_no')   AS tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cleaned_grp_ri'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
