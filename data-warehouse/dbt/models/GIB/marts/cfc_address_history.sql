-- source: stg_cfc_address  pk: cfcpolicy
SELECT
  cfcpolicy,
  pobox,
  new_pobox,
  new_boxno,
  new_postcode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcpolicy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_address') }}
ORDER BY cfcpolicy, valid_from
