-- source: stg_hte_frontend_screens_register  pk: rn_
SELECT
  rn_,
  fsr_id,
  fsr_target_system,
  fsr_description,
  fsr_screen_fields,
  fsr_screen_name,
  fsr_short_description,
  fsr_varies,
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
FROM {{ ref('stg_cop_hte_frontend_screens_register') }}
ORDER BY rn_, valid_from
