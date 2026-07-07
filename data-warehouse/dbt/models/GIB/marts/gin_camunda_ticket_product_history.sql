-- source: stg_gin_camunda_ticket_product  pk: tcktp_id
SELECT
  tcktp_id,
  tcktp_tckt_code,
  tcktp_prod_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcktp_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_camunda_ticket_product') }}
ORDER BY tcktp_id, valid_from
