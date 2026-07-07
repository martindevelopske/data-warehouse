-- source: stg_tqc_districts  pk: dist_code
SELECT
  dist_code,
  dist_cou_code,
  dist_sht_desc,
  dist_name,
  dist_sts_code,
  dist_fetched_from_aims,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dist_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_districts') }}
ORDER BY dist_code, valid_from
