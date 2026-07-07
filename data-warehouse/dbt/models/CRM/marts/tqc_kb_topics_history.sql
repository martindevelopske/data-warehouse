-- source: stg_tqc_kb_topics  pk: tkbt_id
SELECT
  tkbt_id,
  tkbt_order,
  tkbt_sht_desc,
  tkbt_desc,
  tkbt_parent_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tkbt_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_kb_topics') }}
ORDER BY tkbt_id, valid_from
