-- source: CRM.tq_crm.tqc_transfers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_code')   AS tt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_type') AS tt_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_date') AS tt_trans_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_trans_to_code') AS tt_trans_to_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_to_name') AS tt_trans_to_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_trans_from_code') AS tt_trans_from_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_from_name') AS tt_trans_from_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_done_by') AS tt_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_done_date') AS tt_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized') AS tt_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized_by') AS tt_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized_date') AS tt_authorized_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_transfers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
