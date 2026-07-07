-- source: stg_geminiaclaimspaid  pk: trnctnno
SELECT
  trnctnno,
  trnctndate,
  transtype,
  drcr,
  claimno,
  payeename,
  perilcode,
  perildesc,
  grossamount,
  mandatory,
  quotari,
  surp1,
  surp2,
  fac,
  xol,
  ownri,
  totalri,
  code,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trnctnno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaclaimspaid') }}
ORDER BY trnctnno, valid_from
