-- source: stg_gin_mortgage_dtls_sch  pk: mords_code
SELECT
  mords_code,
  mords_ipu_code,
  mords_details,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mords_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mortgage_dtls_sch') }}
ORDER BY mords_code, valid_from
