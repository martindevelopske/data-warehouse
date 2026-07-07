-- source: stg_gin_web_section_map  pk: wsm_code
SELECT
  wsm_code,
  wsm_sect_code,
  wsm_title,
  wsm_description,
  wsm_scl_code,
  wsm_sht_desc,
  wsm_default_value,
  wsm_required,
  wsm_placeholder,
  wsm_input_value_type,
  wsm_apply_benefit,
  wsm_disabled,
  wsm_option_select_qry,
  wsm_row_num,
  wsm_calc_group,
  wsm_can_add_content,
  wsm_premium_factor,
  wsm_sheet_label,
  wsm_order,
  wsm_prepopulated_fields,
  wsm_tax_inclusive,
  wsm_visible,
  wsm_default_free_limit,
  wsm_default_si,
  wsm_max_value,
  wsm_web_show,
  wsm_apply_short_period_only,
  wsm_default_pvt_max_limit,
  wsm_default_benefit,
  wsm_arg_treat_as_fxd,
  wsm_compute_on,
  wsm_compute_on_base_amount,
  wsm_compute_on_base_percentage,
  wsm_compute_on_si,
  wsm_territorial_code,
  wsm_aims_class_grp,
  wsm_fetched_from_aims,
  wsm_aims_rate,
  wsm_aims_class,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wsm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_section_map') }}
ORDER BY wsm_code, valid_from
