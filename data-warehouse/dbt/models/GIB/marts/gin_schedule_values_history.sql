-- source: stg_gin_schedule_values  pk: schv_code
SELECT
  schv_code,
  schv_narration,
  schv_value,
  schv_scl_code,
  schv_agn_agnt_code,
  schv_bind_code,
  schv_type,
  schv_prev_schv_code,
  schv_mandatory,
  schv_version,
  schv_period,
  schv_organization_code,
  schv_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY schv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_schedule_values') }}
ORDER BY schv_code, valid_from
