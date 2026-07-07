-- source: stg_tqc_evolve_permissions  pk: ep_id
SELECT
  ep_id,
  ep_sht_desc,
  ep_desc,
  ep_parent_id,
  ep_is_sensitive,
  ep_created_by,
  ep_created_at,
  ep_updated_by,
  ep_updated_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ep_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_evolve_permissions') }}
ORDER BY ep_id, valid_from
