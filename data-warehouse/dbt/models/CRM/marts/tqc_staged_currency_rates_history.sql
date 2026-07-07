-- source: stg_tqc_staged_currency_rates  pk: stgcr_code
SELECT
  stgcr_code,
  stgcr_cur_code,
  stgcr_base_cur_code,
  stgcr_rate,
  stgcr_wef,
  stgcr_wet,
  stgcr_created_by,
  stgcr_created_date,
  stgcr_authorized,
  stgcr_authorized_by,
  stgcr_authorized_date,
  modified_by,
  modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY stgcr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_staged_currency_rates') }}
ORDER BY stgcr_code, valid_from
