-- source: GIB.tq_gis.gin_theft_prop  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_thieves_entered') AS the_thieves_entered,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_ipu_code') AS the_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_circum_date_loss') AS the_circum_date_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_value_loss') AS the_value_loss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_recurence_precautions') AS the_recurence_precautions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_record_kept') AS the_record_kept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_occupier') AS the_occupier,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_occup_after_buss') AS the_occup_after_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_watch_man') AS the_watch_man,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_precautions') AS the_precautions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_burglar_alarm') AS the_burglar_alarm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_manufacturer') AS the_manufacturer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_date_installed') AS the_date_installed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_company_instal') AS the_company_instal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_locks') AS the_locks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_grd_floors') AS the_grd_floors,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_trap_doors') AS the_trap_doors,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_cellars') AS the_cellars,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_money_cover') AS the_money_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_alarm_type') AS the_alarm_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_contract') AS the_contract,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_premises_desc') AS the_premises_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_location') AS the_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'the_other_buildings') AS the_other_buildings,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_itemno') AS the_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_qr_code') AS the_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_qsr_code') AS the_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'the_code')  AS the_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_theft_prop'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
