-- source: stg_tqc_formsbkp1303  pk: frm_code
SELECT
  frm_code,
  frm_scr_code,
  frm_id,
  frm_label,
  frm_label_json,
  frm_is_visible,
  frm_order,
  frm_presentation_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY frm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_formsbkp1303') }}
ORDER BY frm_code, valid_from
