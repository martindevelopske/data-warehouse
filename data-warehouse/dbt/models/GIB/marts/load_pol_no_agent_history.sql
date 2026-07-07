-- source: stg_load_pol_no_agent  pk: newpolno
SELECT
  newpolno,
  oldpol,
  agntcode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY newpolno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_pol_no_agent') }}
ORDER BY newpolno, valid_from
