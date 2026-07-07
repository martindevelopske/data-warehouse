-- source: stg_temp_schedule_tbl  pk: asset_code
SELECT
  asset_code,
  description,
  cost_price,
  pk,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY asset_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_schedule_tbl') }}
ORDER BY asset_code, valid_from
