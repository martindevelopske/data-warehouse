-- source: stg_gin_quot_product_agencies  pk: qpa_code
SELECT
  qpa_code,
  qpa_qp_code,
  qpa_agn_code,
  qpa_agn_sht_desc,
  qpa_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_product_agencies') }}
ORDER BY qpa_code, valid_from
