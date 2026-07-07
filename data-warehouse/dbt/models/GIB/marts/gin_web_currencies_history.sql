-- source: stg_gin_web_currencies  pk: cur_code
SELECT
  cur_code,
  cur_symbol,
  cur_desc,
  cur_rnd,
  cur_num_word,
  cur_decimal_word,
  cur_web_default,
  cur_created_date,
  cur_updated_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cur_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_currencies') }}
ORDER BY cur_code, valid_from
