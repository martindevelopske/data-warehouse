-- source: stg_screen_fields  pk: sf_id
SELECT
  sf_id,
  sf_default_value,
  sf_screen_id,
  sf_enabled,
  sf_hidden,
  sf_is_mandatory,
  sf_read_only,
  sf_label,
  sf_max,
  sf_min,
  sf_name,
  sf_placeholder,
  sf_regex_value,
  sf_tool_tip,
  sf_type,
  fields_fsr_id,
  sf_order,
  sf_options_url,
  sf_depends_on,
  sf_validation_rules,
  sf_priority,
  sf_schedule_level,
  sf_applicable_level,
  sf_data_source,
  sf_data_source_type,
  sf_data_source_field,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sf_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_screen_fields') }}
ORDER BY sf_id, valid_from
