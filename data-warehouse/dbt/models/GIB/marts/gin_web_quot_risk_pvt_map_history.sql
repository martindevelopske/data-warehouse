-- source: stg_gin_web_quot_risk_pvt_map  pk: code
SELECT
  code,
  pvt_qrl_code,
  pvt_qr_code,
  pri_qr_code,
  quot_code,
  sect_code,
  bind_code,
  covt_code,
  pri_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_quot_risk_pvt_map') }}
ORDER BY code, valid_from
