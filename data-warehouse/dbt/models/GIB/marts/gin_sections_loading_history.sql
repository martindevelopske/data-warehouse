-- source: stg_gin_sections_loading  pk: gsl_code
SELECT
  gsl_code,
  gsl_section_code,
  gsl_policy_no,
  gsl_risk_code,
  gsl_section_risk_id,
  gsl_section_sht_desc,
  gsl_section_rate,
  gsl_section_value,
  gsl_section_premium,
  gsl_loaded,
  gsl_remarks,
  gsl_batch_no,
  gsl_loaded_by,
  gsl_loaded_dt,
  gsl_last_validated_by,
  gsl_last_validated_dt,
  gsl_ipu_code,
  gsl_pil_code,
  gsl_pol_batch_no,
  gsl_bind_code,
  gsl_scl_code,
  gsl_sect_code,
  gsl_sect_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sections_loading') }}
ORDER BY gsl_code, valid_from
