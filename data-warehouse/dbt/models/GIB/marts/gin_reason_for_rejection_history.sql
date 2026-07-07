-- source: stg_gin_reason_for_rejection  pk: rfrj_code
SELECT
  rfrj_code,
  rfrj_desc,
  rfrj_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rfrj_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reason_for_rejection') }}
ORDER BY rfrj_code, valid_from
