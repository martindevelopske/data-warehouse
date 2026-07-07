-- source: stg_temp_form_fields  pk: fm_code
SELECT
  fm_code,
  fm_module,
  fm_field_name,
  fm_mandatory,
  fm_field_label,
  fm_visible,
  fm_screen_name,
  fm_disabled,
  fm_lms_mandatory,
  fm_gis_mandatory,
  fm_group_id,
  fm_ui_id,
  fm_session_id,
  fm_group_ordering,
  fm_validate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_form_fields') }}
ORDER BY fm_code, valid_from
