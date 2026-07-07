-- source: GIB.tq_gis.qtclients_nairobinai  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_client_cod') AS qcclients_client_cod,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients____insured') AS qcclients____insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_address_1_') AS qcclients_address_1_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_address2__') AS qcclients_address2__,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_address3__') AS qcclients_address3__,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_address4__') AS qcclients_address4__,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_address5') AS qcclients_address5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_phone1____') AS qcclients_phone1____,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_phone2____') AS qcclients_phone2____,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_fax') AS qcclients_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_email_____') AS qcclients_email_____,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qcclients_pin') AS qcclients_pin,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qtclients_nairobinai'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
