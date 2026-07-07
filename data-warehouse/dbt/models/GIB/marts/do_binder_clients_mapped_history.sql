-- source: stg_do_binder_clients_mapped  pk: boxid
SELECT
  boxid,
  name,
  prpcode,
  agtcode,
  boxprefix,
  bbf_code,
  status,
  statusdate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY boxid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_do_binder_clients_mapped') }}
ORDER BY boxid, valid_from
