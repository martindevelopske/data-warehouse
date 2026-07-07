-- source: GIB.tq_gis.gis_cheques_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_chq_code') AS gcs_chq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_voucher_no') AS gcs_chq_voucher_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_voucher_date') AS gcs_chq_voucher_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_item') AS gcs_chq_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_chq_amount') AS gcs_chq_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_payee') AS gcs_chq_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_status') AS gcs_chq_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_no') AS gcs_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_dt') AS gcs_chq_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_posted_by') AS gcs_chq_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_posted_dt') AS gcs_chq_posted_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_status_desc') AS gcs_chq_status_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_status_dt') AS gcs_chq_status_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_contra') AS gcs_chq_contra,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_chq_contra_dt') AS gcs_chq_contra_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_cheques_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
