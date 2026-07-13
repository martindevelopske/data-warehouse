-- source: stg_tqc_currency_rates  pk: crt_code
SELECT
  crt_code,
  crt_cur_code,
  crt_rate,
  crt_date,
  crt_base_cur_code,
  crt_wef,
  crt_wet,
  crt_created_by,
  crt_updated_by,
  crt_created_date,
  crt_updated_date,
  crt_stgcr_code,
  crt_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_currency_rates') }}
ORDER BY crt_code, valid_from
