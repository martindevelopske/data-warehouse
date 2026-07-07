-- source: stg_edm_docs  pk: ed_function
SELECT
  ed_function,
  ed_par_type,
  ed_doc_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ed_function ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_edm_docs') }}
ORDER BY ed_function, valid_from
