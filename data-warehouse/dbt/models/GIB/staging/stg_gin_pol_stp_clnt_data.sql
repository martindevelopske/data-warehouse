-- source: GIB.tq_gis.gin_pol_stp_clnt_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'psc_code')  AS psc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_sht_desc') AS psc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_surname') AS psc_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_other_names') AS psc_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_post_add') AS psc_post_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_town') AS psc_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_postal_code') AS psc_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_country') AS psc_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_tel1') AS psc_tel1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_tel2') AS psc_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_fax')  AS psc_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_agnt_clnt_id') AS psc_agnt_clnt_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psc_transfered') AS psc_transfered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_stp_clnt_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
