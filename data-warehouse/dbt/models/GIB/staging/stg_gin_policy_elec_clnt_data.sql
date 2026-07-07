-- source: GIB.tq_gis.gin_policy_elec_clnt_data  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdc_code')  AS pdc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_sht_desc') AS pdc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_surname') AS pdc_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_other_names') AS pdc_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_post_add') AS pdc_post_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_town') AS pdc_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_postal_code') AS pdc_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_country') AS pdc_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_tel1') AS pdc_tel1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_tel2') AS pdc_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_fax')  AS pdc_fax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdc_pol_batch_no') AS pdc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_agnt_clnt_id') AS pdc_agnt_clnt_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_transfered') AS pdc_transfered,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdc_quot_code') AS pdc_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_endorsement_no') AS pdc_endorsement_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_pol_policy_no') AS pdc_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdc_ped_code') AS pdc_ped_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_lname') AS pdc_lname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_id_no') AS pdc_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdc_pin_no') AS pdc_pin_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_policy_elec_clnt_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
