-- source: stg_gin_cert_print_areas  pk: cpa_code
SELECT
  cpa_code,
  cpa_ctc_code,
  cpa_brn_code,
  cpa_name,
  cpa_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_print_areas') }}
ORDER BY cpa_code, valid_from
