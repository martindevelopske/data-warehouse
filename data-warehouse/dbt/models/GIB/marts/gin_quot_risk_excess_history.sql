-- source: stg_gin_quot_risk_excess  pk: qre_code
SELECT
  qre_code,
  qre_qr_code,
  qre_excesses,
  code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qre_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risk_excess') }}
ORDER BY qre_code, valid_from
