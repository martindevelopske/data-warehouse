-- source: stg_gin_xol_reinstatements  pk: xr_code
SELECT
  xr_code,
  xr_xols_code,
  xr_claim_no,
  xr_xol_reinstated,
  xr_xas_code,
  xr_rein_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_reinstatements') }}
ORDER BY xr_code, valid_from
