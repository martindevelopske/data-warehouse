-- source: stg_tqc_system_bpm_tickets  pk: tqsbt_id
SELECT
  tqsbt_id,
  tqsbt_sys_code,
  tqsbt_sys_module,
  tqsbt_execution_id,
  tqsbt_ticket_no,
  tqsbt_ticket_code,
  tqsbt_ticket_desc,
  tqsbt_ticket_active,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqsbt_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_bpm_tickets') }}
ORDER BY tqsbt_id, valid_from
