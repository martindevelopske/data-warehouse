-- source: stg_cert_prn  pk: cprn_insured
SELECT
  cprn_insured,
  cprn_pol_no,
  cprn_cover_from,
  cprn_cover_to,
  cprn_time,
  cprn_reg_no,
  cprn_issued_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cprn_insured ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cert_prn') }}
ORDER BY cprn_insured, valid_from
