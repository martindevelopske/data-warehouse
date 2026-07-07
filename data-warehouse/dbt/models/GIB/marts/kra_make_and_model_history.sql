-- source: stg_kra_make_and_model  pk: make
SELECT
  make,
  model,
  body_type,
  make_loaded,
  model_loaded,
  body_loaded,
  make_seq,
  model_seq,
  body_seq,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY make ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_kra_make_and_model') }}
ORDER BY make, valid_from
