-- source: stg_tqc_agency_registration  pk: areg_code
SELECT
  areg_code,
  areg_agn_code,
  areg_year,
  areg_reg_no,
  areg_wef,
  areg_wet,
  areg_accepted,
  areg_grace_prd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY areg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_registration') }}
ORDER BY areg_code, valid_from
