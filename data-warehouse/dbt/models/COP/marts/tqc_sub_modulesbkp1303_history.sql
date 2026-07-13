-- source: stg_tqc_sub_modulesbkp1303  pk: sbm_code
SELECT
  sbm_code,
  sbm_mod_code,
  sbm_id,
  sbm_label,
  sbm_label_json,
  sbm_is_visible,
  sbm_order,
  sbm_presentation_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sbm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sub_modulesbkp1303') }}
ORDER BY sbm_code, valid_from
