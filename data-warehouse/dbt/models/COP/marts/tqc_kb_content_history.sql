-- source: stg_tqc_kb_content  pk: tkbc_id
SELECT
  tkbc_id,
  tkbc_tkbt_id,
  tkbc_order,
  tkbc_content,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tkbc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_kb_content') }}
ORDER BY tkbc_id, valid_from
