-- source: GIB.tq_gis.gin_livestock_clms  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lstk_code') AS lstk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_breed') AS lstk_breed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_cmb_claim_no') AS lstk_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_insurer_tag') AS lstk_insurer_tag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_owner_mark') AS lstk_owner_mark,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_species') AS lstk_species,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lstk_age')  AS lstk_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_last_calv_dt') AS lstk_last_calv_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lstk_height') AS lstk_height,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lstk_val_bfore_illnes') AS lstk_val_bfore_illnes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_cause_of_death') AS lstk_cause_of_death,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_post_mortem') AS lstk_post_mortem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lstk_full_att') AS lstk_full_att,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_livestock_clms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
