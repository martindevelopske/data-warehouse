-- source: GIB.tq_gis.med_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_id')   AS pdct_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_typ_id_pdct_grp') AS pdct_typ_id_pdct_grp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_typ_id_entry_mode') AS pdct_typ_id_entry_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_code') AS pdct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_description') AS pdct_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_class_number') AS pdct_class_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_min_members') AS pdct_min_members,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_max_members') AS pdct_max_members,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_max_definable_limit') AS pdct_max_definable_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_min_definable_limit') AS pdct_min_definable_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_comm_rate') AS pdct_comm_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_nhif_exempt') AS pdct_nhif_exempt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdct_last_policy_no') AS pdct_last_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_std_pol_doc') AS pdct_std_pol_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_open_cover') AS pdct_open_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_action_on_undefined_limit') AS pdct_action_on_undefined_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_claim_family_limit') AS pdct_claim_family_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_pol_number_reset') AS pdct_pol_number_reset,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdct_prefix_mandatory') AS pdct_prefix_mandatory,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'med_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
