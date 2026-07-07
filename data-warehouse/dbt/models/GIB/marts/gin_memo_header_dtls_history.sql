-- source: stg_gin_memo_header_dtls  pk: memdtls_code
SELECT
  memdtls_code,
  memdtls_memh_code,
  memdtls_memdet_code,
  memdtls_detail,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY memdtls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_memo_header_dtls') }}
ORDER BY memdtls_code, valid_from
