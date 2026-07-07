-- source: stg_gin_quot_risk_section_perils  pk: qrspr_code
SELECT
  qrspr_code,
  qrspr_qr_quot_code,
  qrspr_qr_code,
  qrspr_scl_code,
  qrspr_sect_code,
  qrspr_sect_sht_desc,
  qrspr_per_code,
  qrspr_per_sht_desc,
  qrspr_mandatory,
  qrspr_peril_limit,
  qrspr_peril_type,
  qrspr_si_or_limit,
  qrspr_sec_code,
  qrspr_excess_type,
  qrspr_excess,
  qrspr_excess_min,
  qrspr_excess_max,
  qrspr_expire_on_claim,
  qrspr_bind_code,
  qrspr_person_limit,
  qrspr_claim_limit,
  qrspr_desc,
  qrspr_bind_type,
  qrspr_sspr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrspr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risk_section_perils') }}
ORDER BY qrspr_code, valid_from
