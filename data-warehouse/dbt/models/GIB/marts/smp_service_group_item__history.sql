-- source: stg_smp_service_group_item_  pk: owner
SELECT
  owner,
  group_name,
  object_name,
  object_type,
  isagroup,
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
FROM {{ ref('stg_smp_service_group_item_') }}
ORDER BY owner, valid_from
