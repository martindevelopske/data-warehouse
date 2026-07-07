-- source: GIB.tq_gis.gin_machinery_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_code')  AS mas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_ipu_code') AS mas_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_item_no') AS mas_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_item_qty') AS mas_item_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mas_item_desc') AS mas_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mas_deductible_amt') AS mas_deductible_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_amt')   AS mas_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mas_deductible_yn') AS mas_deductible_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_manufacture_year') AS mas_manufacture_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_qr_code') AS mas_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mas_qsr_code') AS mas_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mas_revltions') AS mas_revltions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mas_tpl')  AS mas_tpl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_machinery_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
