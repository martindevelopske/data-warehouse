-- source: stg_smp_auto_discovery_parms_  pk: owner
SELECT
  owner,
  ad_frequency,
  ad_conn_timeout,
  ad_update_frequency,
  ad_update_count,
  ad_enable,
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
FROM {{ ref('stg_smp_auto_discovery_parms_') }}
ORDER BY owner, valid_from
