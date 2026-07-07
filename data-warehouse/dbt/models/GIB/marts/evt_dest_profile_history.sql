-- source: stg_evt_dest_profile  pk: destination_name
SELECT
  destination_name,
  notify_oper_on_duty,
  profile_id,
  send_snmp_trap,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY destination_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_dest_profile') }}
ORDER BY destination_name, valid_from
