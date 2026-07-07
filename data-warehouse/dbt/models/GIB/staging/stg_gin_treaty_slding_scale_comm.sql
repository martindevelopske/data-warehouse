-- source: GIB.tq_gis.gin_treaty_slding_scale_comm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_code') AS tssc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_rei_code') AS tssc_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_written_prem') AS tssc_written_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_outgoing_prem') AS tssc_outgoing_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_incoming_prem') AS tssc_incoming_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_eanred_prem') AS tssc_eanred_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_claims_paid') AS tssc_claims_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_incoming_loss') AS tssc_incoming_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_outgoing_loss') AS tssc_outgoing_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_incurred_loss') AS tssc_incurred_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_loss_ratio') AS tssc_loss_ratio,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_provsnal_comm') AS tssc_provsnal_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_add_ref_comm') AS tssc_add_ref_comm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssc_prepared_by') AS tssc_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssc_prepared_date') AS tssc_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssc_authorized') AS tssc_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssc_authorized_date') AS tssc_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssc_authorized_by') AS tssc_authorized_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssc_add_ref_amount') AS tssc_add_ref_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_slding_scale_comm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
