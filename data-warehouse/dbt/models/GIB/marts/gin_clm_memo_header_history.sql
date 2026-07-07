-- source: stg_gin_clm_memo_header  pk: clmemh_code
SELECT
  clmemh_code,
  clmemh_clmemo_code,
  clmemh_memo_code,
  clmemh_memo_subject,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clmemh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_memo_header') }}
ORDER BY clmemh_code, valid_from
