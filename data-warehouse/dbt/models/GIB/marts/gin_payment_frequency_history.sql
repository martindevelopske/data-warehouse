-- source: stg_gin_payment_frequency  pk: qpf_code
SELECT
  qpf_code,
  qpf_name,
  qpf_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qpf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_payment_frequency') }}
ORDER BY qpf_code, valid_from
