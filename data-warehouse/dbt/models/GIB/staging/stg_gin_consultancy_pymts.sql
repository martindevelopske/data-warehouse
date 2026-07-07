-- source: GIB.tq_gis.gin_consultancy_pymts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_code')  AS cop_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_gsp_code') AS cop_gsp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_date') AS cop_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_fee_amt') AS cop_fee_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_paid') AS cop_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_pol_batch_no') AS cop_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_prepared_by') AS cop_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_authorized') AS cop_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_authorized_by') AS cop_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cop_authorize_date') AS cop_authorize_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_cur_code') AS cop_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_quot_code') AS cop_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_consultancy_pymts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
