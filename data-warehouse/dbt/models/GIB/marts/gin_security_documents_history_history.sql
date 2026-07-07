-- source: stg_gin_security_documents_history  pk: sdc_code
SELECT
  sdc_code,
  sdc_self_insured,
  sdc_ipu_code,
  sdc_cover_from,
  sdc_cover_to,
  sdc_policy_no,
  sdc_cover_types,
  sdc_sdt_code,
  sdc_insurance_company,
  sdc_risk_id,
  sdc_risk_value,
  sdc_pol_ren_endos_no,
  sdc_pol_batch_no,
  sdc_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_security_documents_history') }}
ORDER BY sdc_code, valid_from
