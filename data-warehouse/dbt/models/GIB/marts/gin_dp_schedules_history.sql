-- source: stg_gin_dp_schedules  pk: dsch_code
SELECT
  dsch_code,
  dsch_sect_code,
  dsch_item_name,
  dsch_item_value,
  dsch_qrl_code,
  dsch_qr_code,
  dsch_item_model,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dsch_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dp_schedules') }}
ORDER BY dsch_code, valid_from
