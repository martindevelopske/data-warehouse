-- source: GIB.tq_gis.monthly_movement_os  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mode1')    AS mode1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'revised')   AS revised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmrev_date_authorised') AS clmrev_date_authorised,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paid')      AS paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpv_authorised_dt') AS cpv_authorised_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auth_dates') AS auth_dates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auth_year') AS auth_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auth_month') AS auth_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'month')    AS month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_code') AS cmb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_desc') AS cmb_loss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_date_time') AS cmb_loss_date_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_id') AS cmb_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'monthly_movement_os'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
