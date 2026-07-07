-- source: stg_gin_risk_taxes  pk: risktx_ipp_code
SELECT
  risktx_ipp_code,
  risktx_ipu_code,
  risktx_trnt_code,
  risktx_amount,
  risktx_rate,
  risktx_rate_type,
  risktx_rate_desc,
  risktx_session_id,
  risktx_endos_def,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY risktx_ipp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_taxes') }}
ORDER BY risktx_ipp_code, valid_from
