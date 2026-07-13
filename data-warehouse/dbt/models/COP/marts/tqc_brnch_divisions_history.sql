-- source: stg_tqc_brnch_divisions  pk: bdiv_code
SELECT
  bdiv_code,
  bdiv_brn_code,
  bdiv_div_code,
  bdiv_wef,
  bdiv_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bdiv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_brnch_divisions') }}
ORDER BY bdiv_code, valid_from
