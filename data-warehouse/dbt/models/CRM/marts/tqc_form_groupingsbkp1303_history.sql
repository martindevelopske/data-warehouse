-- source: stg_tqc_form_groupingsbkp1303  pk: frg_code
SELECT
  frg_code,
  frg_frm_code,
  frg_id,
  frg_label,
  frg_label_json,
  frg_order,
  frg_scr_code,
  frg_is_visible,
  frg_sbm_code,
  frg_presentation_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_form_groupingsbkp1303') }}
ORDER BY frg_code, valid_from
