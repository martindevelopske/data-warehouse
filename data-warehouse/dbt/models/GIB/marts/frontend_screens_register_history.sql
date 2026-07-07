-- source: stg_frontend_screens_register  pk: fsr_id
SELECT
  fsr_id,
  fsr_description,
  fsr_screen_fields,
  fsr_screen_name,
  fsr_short_description,
  fsr_target_system,
  fsr_varies,
  fsr_applicable_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fsr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_frontend_screens_register') }}
ORDER BY fsr_id, valid_from
