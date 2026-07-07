-- source: stg_gin_third_party_advocates  pk: tpa_code
SELECT
  tpa_code,
  tpa_gcc_code,
  tpa_spr_code,
  tpa_tpi_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_third_party_advocates') }}
ORDER BY tpa_code, valid_from
