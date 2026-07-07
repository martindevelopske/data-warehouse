-- source: GIB.tq_gis.hte_tqc_ticket_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tty_code')  AS tty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tty_version') AS tty_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tty_description') AS tty_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tty_short_description') AS tty_short_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_tqc_ticket_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
