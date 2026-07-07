-- source: stg_tqc_communication_modes  pk: communication_mode_id
SELECT
  communication_mode_id,
  communication_mode_name,
  communication_mode_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY communication_mode_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_communication_modes') }}
ORDER BY communication_mode_id, valid_from
