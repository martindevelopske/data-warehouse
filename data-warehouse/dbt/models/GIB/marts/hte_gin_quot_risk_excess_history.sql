-- source: stg_hte_gin_quot_risk_excess  pk: rn_
SELECT
  rn_,
  qre_code,
  qre_qr_code,
  qre_excesses,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_quot_risk_excess') }}
ORDER BY rn_, valid_from
