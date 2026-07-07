-- source: GIB.tq_gis.bcm_contact_ref  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'staffno')  AS staffno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'national_id') AS national_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staffname') AS staffname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_usr_id') AS gis_usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telno')    AS telno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alttelno') AS alttelno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcmrole')  AS bcmrole,
  JSONExtractString(if(op = 'd', before_data, after_data), 'residence') AS residence,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_know_residence') AS staff_know_residence,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcm_function') AS bcm_function,
  JSONExtractString(if(op = 'd', before_data, after_data), 'update_date') AS update_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'updateby') AS updateby,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exit_date') AS exit_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'join_date') AS join_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_update') AS user_update,
  JSONExtractString(if(op = 'd', before_data, after_data), 'year_update') AS year_update,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'bcm_contact_ref'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
