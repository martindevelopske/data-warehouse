-- source: GIB.tq_gis.gin_electronic_equip_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_code') AS gees_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_ipu_code') AS gees_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_item') AS gees_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_qty')  AS gees_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_equip_desc') AS gees_equip_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_deductible') AS gees_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_sum_insured') AS gees_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_deductible_yn') AS gees_deductible_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_qr_code') AS gees_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gees_qsr_code') AS gees_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_item_serial') AS gees_item_serial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_manufacture_year') AS gees_manufacture_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_no')  AS gees_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_replacement_val') AS gees_replacement_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gees_excess') AS gees_excess,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_electronic_equip_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
