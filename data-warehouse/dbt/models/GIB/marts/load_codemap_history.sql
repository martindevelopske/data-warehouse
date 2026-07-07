-- source: stg_load_codemap  pk: new_subc
SELECT
  new_subc,
  new_pdt,
  old_pdt,
  description,
  ctype,
  old_sec,
  id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY new_subc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_codemap') }}
ORDER BY new_subc, valid_from
