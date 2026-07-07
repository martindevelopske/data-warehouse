-- source: stg_gin_certificate_print  pk: cerp_pcq_code
SELECT
  cerp_pcq_code,
  cerp_user,
  cerp_user_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cerp_pcq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_certificate_print') }}
ORDER BY cerp_pcq_code, valid_from
