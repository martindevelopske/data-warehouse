-- source: stg_gin_treaty_type_groups_drp  pk: trtg_code
SELECT
  trtg_code,
  trtg_sht_desc,
  trtg_desc,
  trtg_trt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trtg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_type_groups_drp') }}
ORDER BY trtg_code, valid_from
