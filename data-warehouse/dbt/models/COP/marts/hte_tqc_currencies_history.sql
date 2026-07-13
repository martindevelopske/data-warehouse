-- source: stg_hte_tqc_currencies  pk: rn_
SELECT
  rn_,
  cur_rnd,
  cur_code,
  cur_created_date,
  cur_modified_date,
  cur_created_by,
  cur_decimal_word,
  cur_desc,
  cur_modified_by,
  cur_num_word,
  cur_symbol,
  cur_web_default,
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
FROM {{ ref('stg_hte_tqc_currencies') }}
ORDER BY rn_, valid_from
