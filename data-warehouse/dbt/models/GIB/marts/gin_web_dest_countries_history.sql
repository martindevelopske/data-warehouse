-- source: stg_gin_web_dest_countries  pk: wdest_cou_id
SELECT
  wdest_cou_id,
  wdest_quot_code,
  wdest_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wdest_cou_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_dest_countries') }}
ORDER BY wdest_cou_id, valid_from
