-- source: stg_gin_court_filed_items  pk: gcf_code
SELECT
  gcf_code,
  gcf_gcc_code,
  gcf_item_desc,
  gcf_item_filed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_filed_items') }}
ORDER BY gcf_code, valid_from
