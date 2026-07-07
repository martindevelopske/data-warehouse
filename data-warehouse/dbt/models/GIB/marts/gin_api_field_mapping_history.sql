-- source: stg_gin_api_field_mapping  pk: afm_id
SELECT
  afm_id,
  afm_ad_id,
  afm_node_path,
  afm_response_field,
  afm_source_table,
  afm_source_column,
  afm_transform_expression,
  afm_data_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY afm_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_api_field_mapping') }}
ORDER BY afm_id, valid_from
