-- source: stg_gin_money_proposal  pk: mon_code
SELECT
  mon_code,
  mon_premises_descn,
  mon_premises_occupants,
  mon_prem_night_occup,
  mon_emp_cash_fidelity,
  mon_distance,
  mon_safe_maker,
  mon_safe_name,
  mon_safe_dimen,
  mon_safe_desc,
  mon_no_of_keys,
  mon_ipp_code,
  mon_ipu_code,
  mon_safe_manfyr,
  mon_safe_weight,
  mon_cash_prem,
  mon_safety_precaution,
  mon_messenger_details,
  mon_previous_loss,
  mon_journey_freq,
  mon_transit_mode,
  mon_sum_insured,
  mon_safe_cover,
  mon_journey_regular,
  mon_val,
  mon_premises,
  mon_territorial_limit,
  mon_qr_code,
  mon_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mon_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_money_proposal') }}
ORDER BY mon_code, valid_from
