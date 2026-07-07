-- source: stg_gin_xol_arrangement_setups  pk: xas_code
SELECT
  xas_code,
  xas_retention_limit,
  xas_uwyr,
  xas_xta_code,
  xas_authorized,
  xas_authorized_by,
  xas_prepared_by,
  xas_prepared_date,
  xas_authorized_date,
  xas_cur_symbol,
  xas_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrangement_setups') }}
ORDER BY xas_code, valid_from
