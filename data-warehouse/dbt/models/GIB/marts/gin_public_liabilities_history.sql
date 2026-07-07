-- source: stg_gin_public_liabilities  pk: lia_code
SELECT
  lia_code,
  lia_tot_emp,
  lia_tot_wages,
  lia_wrk_away,
  lia_elevators,
  lia_repair_state,
  lia_disclaimer_note,
  lia_tckt_disclaimer,
  lia_grg_capacity,
  lia_ipp_code,
  lia_ipu_code,
  lia_air_commodity,
  lia_atomic_energy_comm,
  lia_disclaimer_notice,
  lia_prev_claims,
  lia_profession,
  lia_partners,
  lia_business,
  lia_safety_measures,
  lia_legal_liability,
  lia_indemnity,
  lia_guest_liability,
  lia_guest_indemnity,
  lia_guest_car,
  lia_parking_chrg,
  lia_one_accident,
  lia_premises_desc,
  lia_one_period,
  lia_hotel_applicable,
  lia_qr_code,
  lia_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lia_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_public_liabilities') }}
ORDER BY lia_code, valid_from
