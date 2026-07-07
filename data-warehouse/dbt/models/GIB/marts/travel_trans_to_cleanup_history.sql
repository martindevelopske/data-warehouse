-- source: stg_travel_trans_to_cleanup  pk: batchno
SELECT
  batchno,
  pdt,
  policy,
  cnt,
  agency,
  client,
  curr,
  bcom,
  grsprem,
  man,
  qst,
  fst,
  sst,
  fac,
  own,
  transdate,
  cleaned,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY batchno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_travel_trans_to_cleanup') }}
ORDER BY batchno, valid_from
