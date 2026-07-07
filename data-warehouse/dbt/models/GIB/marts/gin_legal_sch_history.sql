-- source: stg_gin_legal_sch  pk: legal_code
SELECT
  legal_code,
  legal_ipu_code,
  legal_dtls,
  legal_costs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY legal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_legal_sch') }}
ORDER BY legal_code, valid_from
