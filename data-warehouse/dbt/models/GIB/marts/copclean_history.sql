-- source: stg_copclean  pk: cop_code
SELECT
  cop_code,
  comm_date,
  commdbt,
  commrec,
  commdbtref,
  agn_acc,
  commamt,
  comdue,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cop_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_copclean') }}
ORDER BY cop_code, valid_from
