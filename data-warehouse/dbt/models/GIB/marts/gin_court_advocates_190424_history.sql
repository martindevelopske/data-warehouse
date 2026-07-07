-- source: stg_gin_court_advocates_190424  pk: gca_code
SELECT
  gca_code,
  gca_gcc_code,
  gca_apco_code,
  gca_wef_date,
  gca_wet_date,
  gca_email,
  gca_mobile,
  gca_address,
  gca_postal_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_advocates_190424') }}
ORDER BY gca_code, valid_from
