-- source: stg_gin_workmens_clms  pk: wrkc_code
SELECT
  wrkc_code,
  wrkc_cmb_claim_no,
  wrkc_injury_desc,
  wrkc_hospital_details,
  wrkc_wage_rate,
  wrkc_free_fuel,
  wrkc_free_hse,
  wrkc_free_rations,
  wrkc_wage_bk,
  wrkc_drct_employ,
  wrkc_employ_date,
  wrkc_sub_cont_name,
  wrkc_comp_ordinance,
  wrkc_machinery,
  wrkc_good_fencing,
  wrkc_pol_conditions,
  wrkc_casual,
  wrkc_apprentice,
  wrkc_employee_period,
  wrkc_natureof_duties,
  wrkc_supervisor,
  wrkc_disb_duration,
  wrkc_hosp_time,
  wrkc_legal_proceedings,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wrkc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmens_clms') }}
ORDER BY wrkc_code, valid_from
