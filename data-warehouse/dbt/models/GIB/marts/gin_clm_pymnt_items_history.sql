-- source: stg_gin_clm_pymnt_items  pk: cpdi_code
SELECT
  cpdi_code,
  cpdi_desc,
  cpdi_vatable,
  cpdi_whtx,
  cpdi_mandatory,
  cpdi_level,
  cpdi_vat_inclusive,
  cpdi_exciseduty,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpdi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_pymnt_items') }}
ORDER BY cpdi_code, valid_from
