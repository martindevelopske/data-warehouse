-- source: stg_recserrors  pk: mtran_nor
SELECT
  mtran_nor,
  mtran_nod,
  mtran_amountd,
  mtran_amountr,
  mtran_net_amtr,
  mtran_net_amtd,
  mtran_settlementr,
  mtran_settlementd,
  mtran_balancer,
  mtran_balanced,
  netcomcal,
  cop_net_comm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_nor ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_recserrors') }}
ORDER BY mtran_nor, valid_from
