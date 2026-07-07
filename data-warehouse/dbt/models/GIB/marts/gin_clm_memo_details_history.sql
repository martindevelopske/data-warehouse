-- source: stg_gin_clm_memo_details  pk: cmdtls_clmemh_code
SELECT
  cmdtls_clmemh_code,
  cmdtls_memdet_code,
  cmdtls_detail,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmdtls_clmemh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_memo_details') }}
ORDER BY cmdtls_clmemh_code, valid_from
