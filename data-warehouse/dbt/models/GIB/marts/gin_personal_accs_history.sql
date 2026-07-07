-- source: stg_gin_personal_accs  pk: pa_code
SELECT
  pa_code,
  pa_restrict_to_acc,
  pa_ext_travel_abr,
  pa_ext_travel_air,
  pa_ext_travel_car,
  pa_height,
  pa_good_health,
  pa_med_his,
  pa_phy_inf_defect,
  pa_ipp_code,
  pa_ipu_code,
  pa_class,
  pa_dob,
  pa_weight,
  pa_pay_freq,
  pa_income,
  pa_pay_type,
  pa_pay_mode,
  pa_proposal_no,
  pa_kin_name,
  pa_kin_tel,
  pa_qr_code,
  pa_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_personal_accs') }}
ORDER BY pa_code, valid_from
