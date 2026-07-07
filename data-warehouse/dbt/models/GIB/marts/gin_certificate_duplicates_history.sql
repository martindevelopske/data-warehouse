-- source: stg_gin_certificate_duplicates  pk: gcd_code
SELECT
  gcd_code,
  gcd_cert_no,
  gcd_property_id,
  gcd_pol_batch_no,
  gcd_pcq_code,
  gcd_date,
  gcd_error,
  gcd_session,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_certificate_duplicates') }}
ORDER BY gcd_code, valid_from
