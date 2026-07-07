-- source: stg_hte_tqc_form_fields  pk: rn_
SELECT
  rn_,
  fm_code,
  fm_disabled,
  fm_field_label,
  fm_field_name,
  fm_group_id,
  fm_mandatory,
  fm_module,
  fm_screen_name,
  fm_ui_id,
  fm_visible,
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
FROM {{ ref('stg_hte_tqc_form_fields') }}
ORDER BY rn_, valid_from
