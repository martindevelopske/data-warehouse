-- source: GIB.tq_gis.gin_members  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mem_code')  AS mem_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mem_mem_code') AS mem_mem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_seq_no') AS mem_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_surname') AS mem_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_firstnames') AS mem_firstnames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_dob')  AS mem_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_sex')  AS mem_sex,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_id_no') AS mem_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_doj')  AS mem_doj,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_dow')  AS mem_dow,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_blood_group') AS mem_blood_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mem_typ_id_id_type') AS mem_typ_id_id_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_staff_no') AS mem_staff_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mem_dep_code') AS mem_dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_cell_number') AS mem_cell_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mem_marital_status') AS mem_marital_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_members'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
