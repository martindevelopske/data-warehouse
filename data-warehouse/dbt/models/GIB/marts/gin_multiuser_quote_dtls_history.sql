-- source: stg_gin_multiuser_quote_dtls  pk: mcd_code
SELECT
  mcd_code,
  mcd_quot_code,
  mcd_usr_code,
  mcd_scl_code,
  mcd_gen_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_multiuser_quote_dtls') }}
ORDER BY mcd_code, valid_from
