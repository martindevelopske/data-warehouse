-- source: stg_gin_hotel_excesses_sch  pk: hex_code
SELECT
  hex_code,
  hex_pol_batch_no,
  hex_item,
  hex_excess,
  hex_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hex_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hotel_excesses_sch') }}
ORDER BY hex_code, valid_from
