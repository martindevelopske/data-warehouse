-- source: stg_gin_gpa_sch  pk: gpas_code
SELECT
  gpas_code,
  gpas_ipu_code,
  gpas_name_occupation,
  gpas_benefit1,
  gpas_benefit2,
  gpas_max_benefit,
  gpas_benefit_per_wk,
  gpas_benefit_per_accident,
  gpas_age,
  gpas_itemno,
  gpas_beneifit_artf_applia,
  gpas_dismember,
  gpas_accid_death,
  gpas_occupation,
  gpas_est_no,
  gpas_est_annual_earnings,
  gpas_qr_code,
  gpas_qsr_code,
  gpas_repart,
  gpa_for_med,
  gpas_for_med,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gpa_sch') }}
ORDER BY gpas_code, valid_from
