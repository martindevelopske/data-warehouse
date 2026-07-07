-- source: GIB.tq_gis.aki_court_cases_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'court_name') AS court_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_no')  AS case_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcc_award_date') AS gcc_award_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcc_awarded_amount') AS gcc_awarded_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paid')     AS paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'appealed_case') AS appealed_case,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcc_recommend') AS gcc_recommend,
  JSONExtractString(if(op = 'd', before_data, after_data), 'judgement_given') AS judgement_given,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimant_doctor') AS claimant_doctor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auctioneer_dtls') AS auctioneer_dtls,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_court_cases_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
