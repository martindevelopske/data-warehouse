-- source: stg_gin_treaty_arrangements  pk: ta_code
SELECT
  ta_code,
  ta_sht_desc,
  ta_desc,
  ta_type,
  ta_cur_code,
  ta_cur_symbol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ta_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_arrangements') }}
ORDER BY ta_code, valid_from
