-- source: stg_tqc_dynamic_form_fieldsbkp1303  pk: ffl_code
SELECT
  ffl_code,
  ffl_id,
  ffl_type,
  ffl_label,
  ffl_label_json,
  ffl_dynamic_label_json,
  ffl_placeholder_json,
  ffl_tooltip_json,
  ffl_default_value,
  ffl_is_mandatory,
  ffl_is_visible,
  ffl_is_disabled,
  ffl_order,
  ffl_validations_json,
  ffl_conditions_json,
  ffl_options_json,
  ffl_frm_code,
  ffl_frg_code,
  ffl_fsb_code,
  ffl_scr_code,
  ffl_sbm_code,
  ffl_is_protected,
  ffl_show_tooltip,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ffl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dynamic_form_fieldsbkp1303') }}
ORDER BY ffl_code, valid_from
