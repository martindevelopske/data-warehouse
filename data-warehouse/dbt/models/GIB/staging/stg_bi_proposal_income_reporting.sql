-- source: GIB.tq_gis.bi_proposal_income_reporting  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'num_row')   AS num_row,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_proposal_no') AS pol_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proposer') AS proposer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product')  AS product,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proposal_sign_date') AS proposal_sign_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_amount') AS total_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_code')  AS pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prod_option') AS prod_option,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prepared_by') AS prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pay_mode') AS pay_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'installment_prem') AS installment_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'unit_manager') AS unit_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency_manager') AS agency_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'filter_dates') AS filter_dates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'etl_load_date') AS etl_load_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'bi_proposal_income_reporting'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
