-- source: GIB.tq_gis.gin_group_pa_claim_booking  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpb_code')  AS gpb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_cause_of_acc') AS gpb_cause_of_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_injuries') AS gpb_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_prev_injuries') AS gpb_prev_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_tot_disab_wet') AS gpb_tot_disab_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_tot_disab_wef') AS gpb_tot_disab_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_part_disab_wef') AS gpb_part_disab_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_part_disab_wet') AS gpb_part_disab_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_bed_conf_wef') AS gpb_bed_conf_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_bed_conf_wet') AS gpb_bed_conf_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_hse_conf_wef') AS gpb_hse_conf_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_hse_conf_wet') AS gpb_hse_conf_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_cmb_claim_no') AS gpb_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_doc_name') AS gpb_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_doc_addr') AS gpb_doc_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_med_his') AS gpb_med_his,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_oth_ins_clm') AS gpb_oth_ins_clm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpb_pds_code') AS gpb_pds_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_pds_sht_desc') AS gpb_pds_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_doc_attendance') AS gpb_doc_attendance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_personal_doc') AS gpb_personal_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_prev_occup_dtls') AS gpb_prev_occup_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_work_rest_dtls') AS gpb_work_rest_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpb_capable_of_work') AS gpb_capable_of_work,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_group_pa_claim_booking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
