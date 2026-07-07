-- source: GIB.tq_gis.gin_livestock_proposals  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_code')  AS liv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_shed_particulars') AS liv_shed_particulars,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_sole_occupation') AS liv_sole_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_fenced_river') AS liv_fenced_river,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_dip_facility') AS liv_dip_facility,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_dip_freq') AS liv_dip_freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_prvt_dip') AS liv_prvt_dip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_water_holes') AS liv_water_holes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_prvt_vet') AS liv_prvt_vet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_vets_avlbl') AS liv_vets_avlbl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_dist_frm_vet') AS liv_dist_frm_vet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_vet_freq') AS liv_vet_freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_animal_health') AS liv_animal_health,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_injuries') AS liv_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_cont_disease') AS liv_cont_disease,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_branding_mode') AS liv_branding_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_oth_branded_uninsured') AS liv_oth_branded_uninsured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_anim_owner') AS liv_anim_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liv_anim_interest') AS liv_anim_interest,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_ipp_code') AS liv_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'liv_ipu_code') AS liv_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_livestock_proposals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
