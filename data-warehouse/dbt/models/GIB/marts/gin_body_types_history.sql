-- source: stg_gin_body_types  pk: mobd_code
SELECT
  mobd_code,
  mobd_sht_desc,
  mobd_desc,
  mobd_naicom_bd_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mobd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_body_types') }}
ORDER BY mobd_code, valid_from
