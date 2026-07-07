-- source: stg_tqc_modulesbkp1303  pk: mod_code
SELECT
  mod_code,
  mod_id,
  mod_label,
  mod_label_json,
  mod_is_visible,
  mod_order,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_modulesbkp1303') }}
ORDER BY mod_code, valid_from
