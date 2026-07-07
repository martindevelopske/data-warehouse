-- source: stg_smp_auto_discovery_item_  pk: owner
SELECT
  owner,
  ipaddr_byte1,
  ipaddr_byte2,
  ipaddr_byte3,
  ipaddr_byte4,
  ipaddr_byte4_upperlimit,
  ipaddr_byte4_lastused,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY owner ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smp_auto_discovery_item_') }}
ORDER BY owner, valid_from
