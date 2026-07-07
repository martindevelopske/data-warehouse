-- source: stg_gin_quotation_slip_agencies  pk: qsa_code
SELECT
  qsa_code,
  qsa_quos_code,
  qsa_agn_code,
  qsa_agn_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_agencies') }}
ORDER BY qsa_code, valid_from
