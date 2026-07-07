-- source: GIB.tq_gis.gin_motor_others_dtls_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_code')  AS mpo_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_ipu_pol_batch_no') AS mpo_ipu_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_limitations_use') AS mpo_limitations_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_geographical_limits') AS mpo_geographical_limits,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_authorised_driver') AS mpo_authorised_driver,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_garage_capacity') AS mpo_garage_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_ipu_code') AS mpo_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_screen_code') AS mpo_screen_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_deductible_desc') AS mpo_deductible_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_clauses_appl') AS mpo_clauses_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_member') AS mpo_member,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_member_no') AS mpo_member_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_qr_code') AS mpo_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_qsr_code') AS mpo_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_part_type') AS mpo_part_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_part_sno') AS mpo_part_sno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_part_value') AS mpo_part_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_vehicle_cond') AS mpo_vehicle_cond,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_vehicle_use') AS mpo_vehicle_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_driver_dtls') AS mpo_driver_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_other_driver_dtls') AS mpo_other_driver_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_ncd_cert_no') AS mpo_ncd_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_prev_ins_name') AS mpo_prev_ins_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_decl_rmks') AS mpo_decl_rmks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_decl_date') AS mpo_decl_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_others_dtls_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
