-- source: stg_hte_gin_treaty_arrangements  pk: rn_
SELECT
  rn_,
  ta_code,
  ta_cur_code,
  ta_cur_symbol,
  ta_desc,
  ta_sht_desc,
  ta_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_treaty_arrangements') }}
ORDER BY rn_, valid_from
