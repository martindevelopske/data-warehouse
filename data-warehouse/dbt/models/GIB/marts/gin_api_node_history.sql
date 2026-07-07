-- source: stg_gin_api_node  pk: an_id
SELECT
  an_id,
  an_ad_id,
  an_name,
  an_path,
  an_type,
  an_parent_node_path,
  an_group_by_column,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY an_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_api_node') }}
ORDER BY an_id, valid_from
