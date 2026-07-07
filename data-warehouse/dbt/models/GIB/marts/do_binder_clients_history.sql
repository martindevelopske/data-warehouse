-- source: stg_do_binder_clients  pk: agency
SELECT
  agency,
  pdt,
  year,
  sno,
  name,
  prpcode,
  procode,
  agtcode,
  boxfile,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agency ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_do_binder_clients') }}
ORDER BY agency, valid_from
