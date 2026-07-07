-- source: stg_gin_pol_no_tab  pk: gin_pol_no_sequence
SELECT
  gin_pol_no_sequence,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gin_pol_no_sequence ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_no_tab') }}
ORDER BY gin_pol_no_sequence, valid_from
