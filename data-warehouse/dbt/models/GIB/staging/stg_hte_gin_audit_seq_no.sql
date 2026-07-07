-- source: GIB.tq_gis.hte_gin_audit_seq_no  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asn_code')  AS asn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asn_no_from') AS asn_no_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asn_no_to') AS asn_no_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asn_seq_code') AS asn_seq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asn_change_date') AS asn_change_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asn_change_by') AS asn_change_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asn_reason') AS asn_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asn_seq_type') AS asn_seq_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_audit_seq_no'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
