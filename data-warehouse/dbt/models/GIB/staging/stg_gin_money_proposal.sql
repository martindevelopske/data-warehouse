-- source: GIB.tq_gis.gin_money_proposal  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_premises_descn') AS mon_premises_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_premises_occupants') AS mon_premises_occupants,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_prem_night_occup') AS mon_prem_night_occup,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_emp_cash_fidelity') AS mon_emp_cash_fidelity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_distance') AS mon_distance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_maker') AS mon_safe_maker,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_name') AS mon_safe_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_dimen') AS mon_safe_dimen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_desc') AS mon_safe_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_no_of_keys') AS mon_no_of_keys,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_ipp_code') AS mon_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_ipu_code') AS mon_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_manfyr') AS mon_safe_manfyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_weight') AS mon_safe_weight,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_cash_prem') AS mon_cash_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safety_precaution') AS mon_safety_precaution,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_messenger_details') AS mon_messenger_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_previous_loss') AS mon_previous_loss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_journey_freq') AS mon_journey_freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_transit_mode') AS mon_transit_mode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_code')  AS mon_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_sum_insured') AS mon_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_safe_cover') AS mon_safe_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_journey_regular') AS mon_journey_regular,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_val')   AS mon_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mon_premises') AS mon_premises,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_territorial_limit') AS mon_territorial_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_qr_code') AS mon_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mon_qsr_code') AS mon_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_money_proposal'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
