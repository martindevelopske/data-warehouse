-- source: stg_loading_quot_setup  pk: product
SELECT
  product,
  scl_code,
  clause_type,
  clauses,
  value,
  compulsory,
  clause_id,
  load_code,
  loaded,
  error,
  cls_code,
  clause_created,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY product ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_loading_quot_setup') }}
ORDER BY product, valid_from
