-- source: GIB.tq_gis.gin_contr_plant_machine_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_code')  AS cpm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_ipu_code') AS cpm_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_item_no') AS cpm_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_qty')   AS cpm_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_item_desc') AS cpm_item_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_yr_manufacture') AS cpm_yr_manufacture,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_deductible') AS cpm_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_sum_insured') AS cpm_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_deductibles_yn') AS cpm_deductibles_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_qr_code') AS cpm_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_qsr_code') AS cpm_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_tpl')  AS cpm_tpl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_contr_plant_machine_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
