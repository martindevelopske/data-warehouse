-- source: stg_tqc_screensbkp1303  pk: scr_code
SELECT
  scr_code,
  scr_sbm_code,
  scr_id,
  scr_label,
  scr_label_json,
  scr_is_visible,
  scr_order,
  scr_presentation_type,
  scr_target_entity_short_desc,
  scr_title_json,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_screensbkp1303') }}
ORDER BY scr_code, valid_from
