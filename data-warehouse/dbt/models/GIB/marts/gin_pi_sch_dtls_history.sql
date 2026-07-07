-- source: stg_gin_pi_sch_dtls  pk: pisdt_ipu_code
SELECT
  pisdt_ipu_code,
  pisdt_employer,
  pisdt_prop_uw_date,
  pisdt_code,
  pisdt_qr_code,
  pisdt_year_qualif,
  pisdt_speciality_no,
  pisdt_specialization,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pisdt_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pi_sch_dtls') }}
ORDER BY pisdt_ipu_code, valid_from
