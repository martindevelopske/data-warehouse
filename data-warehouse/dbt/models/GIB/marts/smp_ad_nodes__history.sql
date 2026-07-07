-- source: stg_smp_ad_nodes_  pk: owner
SELECT
  owner,
  node,
  remote_name,
  selected_for_discovery,
  discover_state,
  discover_flags,
  discover_time,
  last_contact_attempt,
  sequence,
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
FROM {{ ref('stg_smp_ad_nodes_') }}
ORDER BY owner, valid_from
