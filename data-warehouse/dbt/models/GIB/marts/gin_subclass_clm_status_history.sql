-- source: stg_gin_subclass_clm_status  pk: sclcs_code
SELECT
  sclcs_code,
  sclcs_ucls_code,
  sclcs_scl_code,
  sclcs_wef,
  sclcs_wet,
  sclcs_sspr_code,
  sclcs_mandtry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sclcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subclass_clm_status') }}
ORDER BY sclcs_code, valid_from
