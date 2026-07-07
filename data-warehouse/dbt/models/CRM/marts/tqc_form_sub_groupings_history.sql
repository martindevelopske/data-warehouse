-- source: stg_tqc_form_sub_groupings  pk: fsb_code
SELECT
  fsb_code,
  fsb_frg_code,
  fsb_id,
  fsb_label,
  fsb_label_json,
  fsb_is_visible,
  fsb_add_btn_label_json,
  fsb_order,
  fsb_presentation_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_form_sub_groupings') }}
ORDER BY fsb_code, valid_from
