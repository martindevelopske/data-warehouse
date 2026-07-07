-- source: GIB.tq_gis.gin_stock_float_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfs_code')  AS sfs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfs_ipu_code') AS sfs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfs_property_insured') AS sfs_property_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfs_territorial_limits') AS sfs_territorial_limits,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfs_est_turnover') AS sfs_est_turnover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfs_basis_of_valuation') AS sfs_basis_of_valuation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfs_deductible') AS sfs_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfs_qr_code') AS sfs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfs_qsr_code') AS sfs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_stock_float_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
