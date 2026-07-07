-- source: stg_tqc_activity_participants  pk: particip_id
SELECT
  particip_id,
  particip_act_code,
  particip_aac_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY particip_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_activity_participants') }}
ORDER BY particip_id, valid_from
