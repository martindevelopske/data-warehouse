-- source: GIB.tq_gis.gin_web_categ_prods  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_code') AS wprodc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_ref_code') AS wprodc_ref_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_scl_code') AS wprodc_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_sht_desc') AS wprodc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_is_package') AS wprodc_is_package,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_desc') AS wprodc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_brochure_url') AS wprodc_brochure_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_comparison_type') AS wprodc_comparison_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_is_flexi') AS wprodc_is_flexi,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_title') AS wprodc_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_proposal_document') AS wprodc_proposal_document,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_tax_inclusive') AS wprodc_tax_inclusive,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_unwr_scr_code') AS wprodc_unwr_scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_id') AS wprodc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_nav_url') AS wprodc_nav_url,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_order') AS wprodc_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_brochure_file') AS wprodc_brochure_file,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_categ_prods'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
