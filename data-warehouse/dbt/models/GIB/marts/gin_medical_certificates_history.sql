-- source: stg_gin_medical_certificates  pk: mce_code
SELECT
  mce_code,
  mce_gpb_code,
  mce_patient_name,
  mce_injuries,
  mce_consultation_dt,
  mce_tot_disabld_wet,
  mce_tot_disabld_wef,
  mce_part_disabld_wef,
  mce_part_disabld_wet,
  mce_permanent_disabld,
  mce_injury_pct,
  mce_phy_defects,
  mce_aggravate_pct,
  mce_doc_name,
  mce_qualifications,
  mce_doc_addrs,
  mce_date,
  mce_previous_injuries,
  mce_injury_causes,
  mce_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mce_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_medical_certificates') }}
ORDER BY mce_code, valid_from
