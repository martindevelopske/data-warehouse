-- source: stg_gin_memo_details  pk: memdet_code
SELECT
  memdet_code,
  memdet_content,
  memdet_memo_code,
  memdet_content_bk,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY memdet_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_memo_details') }}
ORDER BY memdet_code, valid_from
