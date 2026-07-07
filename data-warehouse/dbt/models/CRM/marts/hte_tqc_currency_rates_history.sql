-- source: stg_hte_tqc_currency_rates  pk: rn_
SELECT
  rn_,
  crt_rate,
  crt_base_cur_code,
  crt_code,
  crt_created_date,
  crt_cur_code,
  crt_date,
  crt_org_code,
  crt_stgcr_code,
  crt_updated_date,
  crt_wef,
  crt_wet,
  crt_created_by,
  crt_updated_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_currency_rates') }}
ORDER BY rn_, valid_from
