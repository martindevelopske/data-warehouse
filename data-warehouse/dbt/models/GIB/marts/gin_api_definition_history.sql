-- source: stg_gin_api_definition  pk: ad_id
SELECT
  ad_id,
  ad_name,
  ad_base_table,
  ad_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ad_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_api_definition') }}
ORDER BY ad_id, valid_from
