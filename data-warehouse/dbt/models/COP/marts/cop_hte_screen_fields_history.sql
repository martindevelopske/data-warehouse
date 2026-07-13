-- source: stg_hte_screen_fields  pk: rn_
SELECT
  rn_,
  sf_id,
  sf_max,
  sf_min,
  sf_screen_id,
  sf_order,
  sf_applicable_level,
  sf_data_source,
  sf_data_source_field,
  sf_data_source_type,
  sf_default_value,
  sf_depends_on,
  sf_enabled,
  sf_hidden,
  sf_is_mandatory,
  sf_label,
  sf_name,
  sf_options_url,
  sf_placeholder,
  sf_priority,
  sf_read_only,
  sf_regex_value,
  sf_schedule_level,
  sf_tool_tip,
  sf_type,
  sf_validation_rules,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_hte_screen_fields') }}
ORDER BY rn_, valid_from
