-- source: stg_hibernate_sequences  pk: sequence_name
SELECT
  sequence_name,
  next_val,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sequence_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_hibernate_sequences') }}
ORDER BY sequence_name, valid_from
