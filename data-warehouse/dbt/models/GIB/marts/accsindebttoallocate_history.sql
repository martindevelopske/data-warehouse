-- source: stg_accsindebttoallocate  pk: drclntcode
SELECT
  drclntcode,
  drclntype,
  drbal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY drclntcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_accsindebttoallocate') }}
ORDER BY drclntcode, valid_from
