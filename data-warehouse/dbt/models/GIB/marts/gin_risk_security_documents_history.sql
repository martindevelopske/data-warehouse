-- source: stg_gin_risk_security_documents  pk: rsd_code
SELECT
  rsd_code,
  rsd_sdc_code,
  rsd_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rsd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_security_documents') }}
ORDER BY rsd_code, valid_from
