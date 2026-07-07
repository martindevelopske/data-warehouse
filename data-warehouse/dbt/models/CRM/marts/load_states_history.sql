-- source: stg_load_states  pk: sts_code
SELECT
  sts_code,
  sts_cou_code,
  sts_sht_desc,
  sts_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_states') }}
ORDER BY sts_code, valid_from
