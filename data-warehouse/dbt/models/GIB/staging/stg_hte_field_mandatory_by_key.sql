-- source: GIB.tq_gis.hte_field_mandatory_by_key  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_field_id') AS fmbk_field_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_id')   AS fmbk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_key_identifier') AS fmbk_key_identifier,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmbk_filter_key') AS fmbk_filter_key,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_field_mandatory_by_key'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
