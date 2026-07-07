-- source: stg_gin_subcl_sect_premfactors  pk: sspf_code
SELECT
  sspf_code,
  sspf_prf_code,
  sspf_sec_sect_code,
  sspf_sec_scl_code,
  sspf_wef,
  sspf_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sspf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sect_premfactors') }}
ORDER BY sspf_code, valid_from
