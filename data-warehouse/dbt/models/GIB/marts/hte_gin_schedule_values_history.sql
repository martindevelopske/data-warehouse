-- source: stg_hte_gin_schedule_values  pk: rn_
SELECT
  rn_,
  schv_agn_agnt_code,
  schv_bind_code,
  schv_code,
  schv_organization_code,
  schv_prev_schv_code,
  schv_scl_code,
  schv_version,
  schv_narration,
  schv_period,
  schv_type,
  schv_value,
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
FROM {{ ref('stg_hte_gin_schedule_values') }}
ORDER BY rn_, valid_from
