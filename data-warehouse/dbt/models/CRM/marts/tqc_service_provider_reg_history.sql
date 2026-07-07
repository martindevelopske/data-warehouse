-- source: stg_tqc_service_provider_reg  pk: sreg_code
SELECT
  sreg_code,
  sreg_spr_code,
  sreg_year,
  sreg_licence_no,
  sreg_wef,
  sreg_wet,
  sreg_accepted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sreg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_provider_reg') }}
ORDER BY sreg_code, valid_from
