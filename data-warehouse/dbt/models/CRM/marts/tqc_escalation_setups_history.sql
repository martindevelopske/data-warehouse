-- source: stg_tqc_escalation_setups  pk: tqes_id
SELECT
  tqes_id,
  tqes_sys_code,
  tqes_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqes_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_escalation_setups') }}
ORDER BY tqes_id, valid_from
