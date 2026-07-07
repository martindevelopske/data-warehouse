-- source: GIB.tq_gis.gin_sec_profile_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_row_num') AS sprofd_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_sprofm_code') AS sprofd_sprofm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_range_from') AS sprofd_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_range_to') AS sprofd_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_no_of_risks') AS sprofd_no_of_risks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_tot_si') AS sprofd_tot_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_avg_si') AS sprofd_avg_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_tot_prem') AS sprofd_tot_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofd_avg_prem') AS sprofd_avg_prem,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sec_profile_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
