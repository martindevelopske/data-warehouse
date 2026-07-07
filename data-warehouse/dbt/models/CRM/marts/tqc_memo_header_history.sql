-- source: stg_tqc_memo_header  pk: memh_code
SELECT
  memh_code,
  memh_comem_code,
  memh_memo_code,
  memh_memo_subject,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY memh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_memo_header') }}
ORDER BY memh_code, valid_from
